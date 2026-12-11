{ pkgs, zen-browser, ... }:

{
  programs = {
    emacs = {
      enable = true;
      package = pkgs.emacs-pgtk;
    };
  };

  home.packages = with pkgs; [
    (prismlauncher.override { jdks = [ jdk25 ]; })
    (rofi.override {
      plugins = [
        rofi-calc
        rofi-emoji
      ];
    })
    _7zz
    age
    claude-code
    arc-theme
    atuin
    awscli2
    bat
    bluetui
    brave-origin
    brightnessctl
    btop
    csvlens
    deadnix
    delta
    dig
    eza
    fd
    file
    fnott
    foot
    fzf
    gcc
    gh
    git-extras
    gnome-sound-recorder
    google-cloud-sdk
    grim
    gucharmap
    herdr
    herdr-core
    idescriptor
    impala
    ironbar
    jetbrains.datagrip
    jq
    just
    lf
    libnotify
    librepods
    lm_sensors
    mpv
    ncdu
    neovim
    nh
    nil
    nixd
    nixfmt
    nodejs-slim_26
    nwg-look
    openssl_oqs
    pamixer
    papirus-icon-theme
    pciutils
    pgcli
    playerctl
    pnpm
    postman-agent
    pspg
    python314
    ripgrep
    ruff
    satty
    signal-desktop
    slurp
    sops
    speedtest-go
    spotifast
    statix
    swaybg
    swayimg
    terraform
    terraform-ls
    thunar
    time
    tree-sitter
    usbutils
    waylock
    wdisplays
    wf-recorder
    wget
    wireguard-tools
    wiremix
    wl-clipboard
    wlr-randr
    wlrctl
    wtype
    xdg-user-dirs
    zapfast
    zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    zsh-autosuggestions
    zsh-completions
    zsh-fast-syntax-highlighting
    zsh-fzf-tab
    zsh-history-substring-search
    zuban
  ];
}
