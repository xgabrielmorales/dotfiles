{ pkgs, ... }:

{
  home.packages = with pkgs; [
    (rofi.override {
      plugins = [
        rofi-calc
        rofi-emoji
      ];
    })
    arc-theme
    brightnessctl
    fnott
    grim
    gucharmap
    ironbar
    libnotify
    nwg-look
    pamixer
    papirus-icon-theme
    playerctl
    satty
    slurp
    swaybg
    thunar
    waylock
    wdisplays
    wf-recorder
    wl-clipboard
    wlr-randr
    wlrctl
    wtype
    xdg-user-dirs
  ];
}
