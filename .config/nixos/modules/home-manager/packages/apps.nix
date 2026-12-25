{ pkgs, zen-browser, ... }:

{
  home.packages = with pkgs; [
    (prismlauncher.override { jdks = [ jdk25 ]; })
    brave-origin
    gnome-sound-recorder
    idescriptor
    librepods
    mpv
    signal-desktop
    spotifast
    swayimg
    zapfast
    zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
