# ~/dotfiles

![rice](https://github.com/xgabrielmorales/dotfiles/assets/50029987/ee183470-b255-4df0-a72e-0c7b33920406)

| Category             | Program                                                       | Configuration                                                                        |
| -------------------- | ------------------------------------------------------------- | ------------------------------------------------------------------------------------ |
| Distro               | [NixOS](https://nixos.org/)                                   | [.config/nixos/](.config/nixos/)                                                     |
| Home                 | [home-manager](https://github.com/nix-community/home-manager) | [.config/nixos/modules/home-manager/](.config/nixos/modules/home-manager/)           |
| Window Manager       | [labwc](https://labwc.github.io/)                             | [.config/labwc/](.config/labwc/)                                                     |
| Login Manager        | [tuigreet](https://github.com/apognu/tuigreet)                | [.config/nixos/modules/desktop/greetd.nix](.config/nixos/modules/desktop/greetd.nix) |
| Status Bar           | [Ironbar](https://github.com/jakestanger/ironbar)             | [.config/ironbar](.config/ironbar)                                                   |
| Window Switcher      | [Rofi](https://github.com/davatorium/rofi)                    | [.config/rofi](.config/rofi)                                                         |
| Notifications        | [fnott](https://codeberg.org/dnkl/fnott)                      | [.config/fnott/fnott.ini](.config/fnott/fnott.ini)                                   |
| Terminal Emulator    | [foot](https://codeberg.org/dnkl/foot)                        | [.config/foot/foot.ini](.config/foot/foot.ini)                                       |
| Terminal Multiplexer | [Herdr](https://herdr.dev/)                                   | [.config/herdr/config.toml](.config/herdr/config.toml)                               |
| Shell                | [Zsh](https://www.zsh.org/)                                   | [.config/zsh/](.config/zsh/)                                                         |
| Shell History        | [Atuin](https://atuin.sh/)                                    | [.config/atuin/config.toml](.config/atuin/config.toml)                               |
| File Manager         | [Lf](https://github.com/gokcehan/lf)                          | [.config/lf](.config/lf)                                                             |
| Text Editor          | [Neovim](https://neovim.io/)                                  | [.config/nvim/](.config/nvim/)                                                       |
| Browser              | [Zen Browser](https://zen-browser.app/)                       | [.config/zen/](.config/zen/)                                                         |

## Security

| Category             | Program                                                                                                | Configuration                                                                                      |
| -------------------- | ------------------------------------------------------------------------------------------------------ | -------------------------------------------------------------------------------------------------- |
| Secure Boot          | [Lanzaboote](https://github.com/nix-community/lanzaboote)                                              | [.config/nixos/modules/core/boot.nix](.config/nixos/modules/core/boot.nix)                         |
| Disk Encryption      | LUKS + Btrfs with [disko](https://github.com/nix-community/disko)                                      | [.config/nixos/modules/system/disko.nix](.config/nixos/modules/system/disko.nix)                   |
| Ephemeral Root       | [Preservation](https://github.com/nix-community/preservation)                                          | [.config/nixos/modules/system/preservation.nix](.config/nixos/modules/system/preservation.nix)     |
| Secrets              | [sops-nix](https://github.com/Mic92/sops-nix) + post-quantum [age](https://github.com/FiloSottile/age) | [.sops.yaml](.sops.yaml)                                                                           |
| Privilege Escalation | [run0](https://www.freedesktop.org/software/systemd/man/latest/run0.html) (no sudo)                    | [.config/nixos/modules/system/users.nix](.config/nixos/modules/system/users.nix)                   |
| Security Key         | YubiKey + PIN with [pam-u2f](https://github.com/Yubico/pam-u2f)                                        | [.config/nixos/modules/hardware/yubikey.nix](.config/nixos/modules/hardware/yubikey.nix)           |
| Screen Locker        | [waylock](https://codeberg.org/ifreund/waylock) + [swayidle](https://github.com/swaywm/swayidle)       | [.config/nixos/modules/home-manager/services.nix](.config/nixos/modules/home-manager/services.nix) |
| USB Allowlist        | [USBGuard](https://github.com/USBGuard/usbguard)                                                       | [.config/nixos/modules/hardware/usbguard.nix](.config/nixos/modules/hardware/usbguard.nix)         |
| Firewall             | NixOS firewall                                                                                         | [.config/nixos/modules/core/firewall.nix](.config/nixos/modules/core/firewall.nix)                 |
| VPN                  | [WireGuard](https://www.wireguard.com/)                                                                | [.config/nixos/modules/services/wireguard.nix](.config/nixos/modules/services/wireguard.nix)       |
| SSH Server           | [OpenSSH](https://www.openssh.com/) over WireGuard                                                     | [.config/nixos/modules/services/ssh.nix](.config/nixos/modules/services/ssh.nix)                   |
| SSH Agent            | [Bitwarden](https://bitwarden.com/help/ssh-agent/)                                                     | [.config/nixos/modules/core/security.nix](.config/nixos/modules/core/security.nix)                 |
| Signed Commits       | [Git](https://git-scm.com/) + SSH signatures                                                           | [.config/git/config](.config/git/config)                                                           |
| Containers           | [Rootless Docker](https://docs.docker.com/engine/security/rootless/)                                   | [.config/nixos/modules/services/docker.nix](.config/nixos/modules/services/docker.nix)             |
