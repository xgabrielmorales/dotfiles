{ ... }:

{
  imports = [
    ../../modules/common.nix

    # Host
    ./disko.nix
    ./hardware-configuration.nix
    ./keyboard.nix
    ./laptop.nix
    ./networking.nix
    ./nvidia.nix

    # Services
    ../../modules/services/steam.nix
    ../../modules/services/wireguard.nix

    # Hardware support
    ../../modules/hardware/iphone-tethering.nix
  ];

  system.stateVersion = "25.05";
}
