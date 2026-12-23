#!/usr/bin/env bash

set -euo pipefail

# Missing tools (eg inside a Docker sandbox)
command -v jq >/dev/null 2>&1 || exit 0

input=$(cat)

model=$(jq -r '.model.display_name' <<<"$input")
ctx=$(jq -r '.context_window.used_percentage // 0' <<<"$input")
session=$(jq -r '.rate_limits.five_hour.used_percentage // 0' <<<"$input")
resets_at=$(jq -r '.rate_limits.five_hour.resets_at // 0' <<<"$input")
effort=$(jq -r '.effort.level // "-"' <<<"$input")
dir=$(jq -r '.workspace.current_dir // .cwd // ""' <<<"$input")

branch=""
if command -v git >/dev/null 2>&1 && [ -n "$dir" ]; then
	branch=$(git -C "$dir" branch --show-current 2>/dev/null || true)
	[ -z "$branch" ] && branch=$(git -C "$dir" rev-parse --short HEAD 2>/dev/null || true)
fi

dir=${dir/#$HOME/\~}

if [ "$resets_at" -gt 0 ]; then
	rem=$(( resets_at - $(date +%s) ))
	[ "$rem" -lt 0 ] && rem=0
	reset=$(printf "%dhr %02d" $(( rem / 3600 )) $(( rem % 3600 / 60 )))
else
	reset="-"
fi

cache="-"
cache_expires_at=$(jq -r '.prompt_cache.expires_at // 0' <<<"$input")
if [ "$cache_expires_at" -gt 0 ]; then
	if [ "$cache_expires_at" -gt "$(date +%s)" ]; then
		cache=$(printf "%(%H:%M:%S)T" "$cache_expires_at")
		today=$(printf "%(%Y-%m-%d)T" -1)
		expiry_day=$(printf "%(%Y-%m-%d)T" "$cache_expires_at")
		[ "$expiry_day" != "$today" ] && cache="$cache $expiry_day"
	else
		cache="expired"
	fi
fi

printf "%s (%s) | Context: %.1f%% | Session: %.1f%% | Reset: %s | Cache: %s\n" \
	"$model" \
	"$effort" \
	"$ctx" \
	"$session" \
	"$reset" \
	"$cache"

if [ -n "$branch" ]; then
	printf "%s (%s)\n" "$dir" "$branch"
else
	printf "%s\n" "$dir"
fi
