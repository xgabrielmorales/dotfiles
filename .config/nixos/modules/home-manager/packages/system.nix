{ pkgs, ... }:

{
  home.packages = with pkgs; [
    bluetui
    btop
    dig
    impala
    lm_sensors
    ncdu
    nh
    pciutils
    speedtest-go
    usbutils
    wireguard-tools
    wiremix
  ];
}
