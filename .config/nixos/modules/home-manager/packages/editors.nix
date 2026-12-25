{ pkgs, ... }:

{
  home.packages = with pkgs; [
    bash-language-server
    deadnix
    docker-language-server
    lua-language-server
    neovim
    nil
    nixd
    nixfmt
    prettierd
    ruff
    rumdl
    rust-analyzer
    statix
    stylua
    terraform-ls
    tombi
    tree-sitter
    typescript-language-server
    vscode-langservers-extracted
    yaml-language-server
    zuban
  ];
}
