{ pkgs, ... }:

{
  programs = {
    labwc.enable = true;
    xfconf.enable = true;
  };
  services = {
    xserver.enable = false;
    gvfs.enable = true;
    speechd.enable = false;
  };
  systemd.user.services.polkit-gnome = {
    description = "polkit-gnome authentication agent";
    wantedBy = [ "graphical-session.target" ];
    wants = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
    };
  };
}
