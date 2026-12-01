_:

{
  services.xserver.enable = false;
  programs.labwc.enable = true;
  programs.xfconf.enable = true;
  services.gvfs.enable = true;
  security.soteria.enable = true; # polkit agent
  services.speechd.enable = false;
}
