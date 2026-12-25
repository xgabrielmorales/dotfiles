{ pkgs, ... }:

{
  home.packages = with pkgs; [
    _7zz
    atuin
    bat
    csvlens
    eza
    fd
    file
    foot
    fzf
    herdr
    jq
    lf
    ripgrep
    time
    wget
    zsh-autosuggestions
    zsh-completions
    zsh-fast-syntax-highlighting
    zsh-fzf-tab
    zsh-history-substring-search
  ];
}
