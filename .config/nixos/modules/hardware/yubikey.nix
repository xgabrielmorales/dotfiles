{
  lib,
  mainUser,
  pkgs,
  ...
}:

let
  u2fKeys = {
    xgm = [ ];
    xgm-work = [
      "QdookhB9vw122256UniaZDnoih/jKt0mpGFg4LxWEdknhXDSt38lmYG858b/qaJtkFQann+8c7mgN9bcmDEhvQ==,RCQNwY/+j1Ry2GrXcPR6nZT9yrUddJUvXwYpl7Hk+p5+rJfDXwA4jHPUV5siJF244CI44zveIJBnMhS3VwIBRA==,es256,+presence"
      "u651bKsgREUob4zTaHVcvVq7YLouHaS9XklgZZ91euA1tXl0TT6eTDm5cZjNKwR+JXXw9WVs0KDtEnOXTqSw+w==,8XoisW67uhqD7JiafiGOlJOZFXCs1p6urf3H9Txli4GMim9U5JkUWscMzKS49KEFNsPGxFlY7/Hfde3gQNfbuQ==,es256,+presence"
    ];
  };
  keys = u2fKeys.${mainUser};
  u2fServices = [
    "sudo"
    "polkit-1"
  ];
in
{
  security.pam = {
    u2f = {
      control = "sufficient";
      settings = {
        cue = true;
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
