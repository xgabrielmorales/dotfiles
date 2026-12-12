{ ... }:

{
  imports = [
    ../../modules/common.nix
    ../../modules/system/disko.nix
    ../../modules/system/preservation.nix

    # Host
    ./disko.nix
    ./hardware-configuration.nix
    ./keyboard.nix
    ./networking.nix
    ./nvidia.nix

    # Hardware support
    ../../modules/hardware/webcam.nix

    # Services
    ../../modules/services/wireguard.nix
  ];

  time.hardwareClockInLocalTime = true;

  system.stateVersion = "25.05";
}
