_:

{
  disko.devices.disk.main = {
    device = "/dev/disk/by-id/nvme-KINGSTON_SNV2S500G_50026B768652D783";
    content.partitions.luks.content.content.subvolumes."/swap".swap.swapfile.size = "16G";
  };
}
