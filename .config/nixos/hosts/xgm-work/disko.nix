_:

{
  disko.devices.disk.main = {
    device = "/dev/disk/by-id/nvme-MTFDKBA512QFM-1BD1AABHA_UQHEQ01J7JFXKV";
    content.partitions.luks.content = {
      settings.crypttabExtraOpts = [
        "fido2-device=auto"
        "token-timeout=5s"
      ];
      content.subvolumes."/swap".swap.swapfile.size = "40G";
    };
  };
}
