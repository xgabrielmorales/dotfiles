{ config, mainUser, ... }:

{
  sops.secrets."usbguard/${mainUser}" = {
    mode = "0600";
    restartUnits = [ "usbguard.service" ];
  };

  services.usbguard = {
    enable = true;
    ruleFile = config.sops.secrets."usbguard/${mainUser}".path;
    implicitPolicyTarget = "block";
    presentDevicePolicy = "apply-policy";
    presentControllerPolicy = "keep";
    insertedDevicePolicy = "apply-policy";
    IPCAllowedUsers = [
      "root"
      mainUser
    ];
    dbus.enable = true;
  };
}
