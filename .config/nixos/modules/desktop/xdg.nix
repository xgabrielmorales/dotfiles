{ pkgs, mainUser, ... }:

{
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.labwc = {
      default = "wlr;*";
      "org.freedesktop.impl.portal.Inhibit" = "none";
    };
    wlr = {
      enable = true;
      settings.screencast = {
        chooser_type = "dmenu";
        chooser_cmd = "${pkgs.rofi}/bin/rofi -dmenu -no-custom -theme /home/${mainUser}/.config/rofi/screenshare/screenshare.rasi -mesg 'Screen Sharing'";
        max_fps = 30;
        exec_before = "/home/${mainUser}/.local/bin/screenshare-hook start";
        exec_after = "/home/${mainUser}/.local/bin/screenshare-hook stop";
      };
    };
  };
}
