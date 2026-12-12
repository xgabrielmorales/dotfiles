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
    ./yubikey.nix

    # Services
    ../../modules/services/wireguard.nix

    # Hardware support
    ../../modules/hardware/iphone-tethering.nix
  ];

  system.stateVersion = "25.05";
}
