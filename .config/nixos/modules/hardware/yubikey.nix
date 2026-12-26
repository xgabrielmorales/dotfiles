{
  lib,
  mainUser,
  pkgs,
  ...
}:

let
  keys = [
    "9/6sChO8MQ4F1Lgt6UlBsq6QkjBq2GtT4m/yIUhV05n0gxunMPdAMRDjtPWt9GES0nC7VfRbdeQm/FEekmMZqg==,crlBzJh1Z66N50VNd4GvS6RQd4jn2N0Zc5Mf9SOgZNhcAo48hZRBG12XBnevlkO3JAu444GoxpCIAjD0zIuObQ==,es256,+presence"
    "bVi+vO9zJeag+99NHTYylbNAvigVMC4x4jpGvVt6I5iTF1PjsAOniDWbQVQF8++b8FoslhknvlFJ+T9DoxsWKA==,dLNrWe+VrMgUeZbcnyBDHHxkK3yNAQlr/yQ+fNY2H8W7TAJ1bd6KsiF0e0Oc7fXFAT7dEjCKKB5E1TskkwmVkA==,es256,+presence"
  ];
  u2fServices = [ "polkit-1" ];
in
{
  security.pam = {
    u2f = {
      control = "sufficient";
      settings = {
        cue = true;
        origin = "pam://xgm";
        pinverification = 1;
        authfile = pkgs.writeText "u2f_keys" (lib.concatStringsSep ":" ([ mainUser ] ++ keys));
      };
    };
    services = lib.genAttrs u2fServices (_: {
      u2f.enable = keys != [ ];
    });
  };
  services = {
    pcscd.enable = true;
    udev = {
      packages = [ pkgs.yubikey-personalization ];
      # Lock all sessions when the YubiKey is unplugged
      extraRules = ''
        ACTION=="remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="1050/*", RUN+="${pkgs.systemd}/bin/loginctl lock-sessions"
      '';
    };
  };
  environment.systemPackages = with pkgs; [
    yubikey-manager
    pam_u2f
  ];
}
