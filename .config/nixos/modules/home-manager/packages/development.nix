{ pkgs, ... }:

{
  home.packages = with pkgs; [
    age
    awscli2
    claude-code
    datagrip
    delta
    gcc
    gh
    git-extras
    google-cloud-sdk
    just
    nodejs-slim_26
    openssl
    pgcli
    pnpm
    postman-agent
    pspg
    python314
    sops
    terraform
  ];
}
