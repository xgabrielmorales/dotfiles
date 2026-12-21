{ lib, ... }:

let
  persist = "/persist";
in
{
  preservation = {
    enable = true;
    preserveAt.${persist} = {
      files = [
        {
          file = "/etc/machine-id";
          inInitrd = true;
        }
        {
          file = "/var/lib/systemd/random-seed";
          how = "symlink";
          inInitrd = true;
          configureParent = true;
        }
      ];
      directories = [
        {
          directory = "/etc/wireguard";
          mode = "0700";
        }
        "/var/lib/bluetooth"
        {
          directory = "/var/lib/sbctl";
          mode = "0700";
        }
        "/var/lib/systemd/timers"
        "/var/log"
        {
          directory = "/var/lib/nixos";
          inInitrd = true;
        }
      ];
    };
  };

  boot.initrd.systemd.services.wipe-root = {
    description = "Replace the root subvolume with a blank one";
    wantedBy = [ "initrd.target" ];
    requires = [ "dev-mapper-cryptroot.device" ];
    after = [
      "dev-mapper-cryptroot.device"
      "systemd-hibernate-resume.service"
    ];
    before = [ "sysroot.mount" ];
    unitConfig.DefaultDependencies = "no";
    serviceConfig.Type = "oneshot";
    script = ''
      mkdir -p /btrfs
      mount -o subvol=/ /dev/mapper/cryptroot /btrfs
      if [ -e /btrfs/root ]; then
        btrfs subvolume delete --recursive /btrfs/root
      fi
      btrfs subvolume create /btrfs/root
      umount /btrfs
    '';
  };

  systemd.suppressedSystemUnits = [ "systemd-machine-id-commit.service" ];

  sops.age.keyFile = lib.mkForce "${persist}/var/lib/sops-nix/keys.txt";

  services.openssh.hostKeys = [
    {
      path = "${persist}/etc/ssh/ssh_host_ed25519_key";
      type = "ed25519";
    }
    {
      path = "${persist}/etc/ssh/ssh_host_rsa_key";
      type = "rsa";
      bits = 4096;
    }
    {
      path = "${persist}/etc/ssh/ssh_host_mldsa44_ed25519_key";
      type = "mldsa44-ed25519";
    }
  ];
}
