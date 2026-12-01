{ ... }:

{
  imports = [
    ../../modules/common.nix

    # Host
    ./hardware-configuration.nix
    ./keyboard.nix
    ./networking.nix
    ./nvidia.nix

    # Hardware support
    ../../modules/hardware/webcam.nix

    # Services
    ../../modules/services/wireguard.nix
  ];

  # Hibernation target (~RAM size)
  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 16 * 1024;
    }
  ];

  time.hardwareClockInLocalTime = true;

  system.stateVersion = "25.05";
}
