_:

{
  services.fwupd.enable = true;
  preservation.preserveAt."/persist".directories = [ "/var/lib/fwupd" ];
}
