{ ... }:

{
  imports = [
    # Core system
    ./core/boot.nix
    ./core/firewall.nix
    ./core/locale.nix
    ./core/nix.nix
    ./core/security.nix
    ./core/sops.nix

    # System settings
    ./system/disko.nix
    ./system/environment.nix
    ./system/fonts.nix
    ./system/packages.nix
    ./system/preservation.nix
    ./system/users.nix

    # Hardware support
    ./hardware/audio.nix
    ./hardware/bluetooth.nix
    ./hardware/fwupd.nix
    ./hardware/nvidia.nix
    ./hardware/yubikey.nix

    # Desktop environment
    ./desktop/labwc.nix
    ./desktop/greetd.nix
    ./desktop/xdg.nix

    # Services
    ./services/docker.nix
    ./services/kubernetes.nix
    ./services/ssh.nix

    # Home Manager
    ./home-manager
  ];
}
