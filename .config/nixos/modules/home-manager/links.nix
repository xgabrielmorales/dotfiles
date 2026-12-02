{
  config,
  mainUser,
  ...
}:

let
  dotfiles = "/home/${mainUser}/dotfiles";
  bin = ".local/bin";
  share = ".local/share";
  link = path: config.lib.file.mkOutOfStoreSymlink "${dotfiles}/${path}";
in
{
  home.file = {
    "${bin}/bookmarks".source = link "${bin}/bookmarks";
    "${bin}/mic-check".source = link "${bin}/mic-check";
    "${bin}/osd".source = link "${bin}/osd";
    "${bin}/power_module".source = link "${bin}/power_module";
    "${bin}/recycle".source = link "${bin}/recycle";
    "${bin}/screenshot".source = link "${bin}/screenshot";
    "${bin}/screenshare-hook".source = link "${bin}/screenshare-hook";
    "${bin}/sort-downloads".source = link "${bin}/sort-downloads";
    "${bin}/sort-screenshots".source = link "${bin}/sort-screenshots";
    "${bin}/toggle-audio-output".source = link "${bin}/toggle-audio-output";
    "${bin}/toggle-hdr".source = link "${bin}/toggle-hdr";
    "${bin}/toggle-ironbar".source = link "${bin}/toggle-ironbar";
    "${bin}/wclone".source = link "${bin}/wclone";
    "${share}/fonts".source = link "${share}/fonts";
    "${share}/themes".source = link "${share}/themes";
  };

  xdg.configFile = {
    "atuin/config.toml".source = link ".config/atuin/config.toml";
    "atuin/themes".source = link ".config/atuin/themes";
    "btop".source = link ".config/btop";
    "claude/CLAUDE.md".source = link ".config/claude/CLAUDE.md";
    "claude/scripts".source = link ".config/claude/scripts";
    "claude/settings.json".source = link ".config/claude/settings.json";
    "claude/skills".source = link ".config/claude/skills";
    "direnv/direnvrc".source = link ".config/direnv/direnvrc";
    "emacs/init.el".source = link ".config/emacs/init.el";
    "fnott".source = link ".config/fnott";
    "foot".source = link ".config/foot";
    "git".source = link ".config/git";
    "gtk-2.0".source = link ".config/gtk-2.0";
    "gtk-3.0".source = link ".config/gtk-3.0";
    "gtk-4.0".source = link ".config/gtk-4.0";
    "herdr/config.toml".source = link ".config/herdr/config.toml";
    "ironbar".source = link ".config/ironbar";
    "k9s".source = link ".config/k9s";
    "labwc".source = link ".config/labwc";
    "lf".source = link ".config/lf";
    "nvim".source = link ".config/nvim";
    "pgcli/config".source = link ".config/pgcli/config";
    "pspg".source = link ".config/pspg";
    "pnpm/config.yaml".source = link ".config/pnpm/config.yaml";
    "rofi".source = link ".config/rofi";
    "soteria".source = link ".config/soteria";
    "wob".source = link ".config/wob";
    "xsettingsd".source = link ".config/xsettingsd";
    "zsh".source = link ".config/zsh";
  };
}
