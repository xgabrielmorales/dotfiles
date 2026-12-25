{ pkgs, ... }:

{
  boot = {
    binfmt.emulatedSystems = [ "aarch64-linux" ];
    consoleLogLevel = 0;
    kernelParams = [
      "quiet"
      "splash"
      "udev.log_level=3"
    ];
    plymouth.enable = true;
    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot = {
        configurationLimit = 5;
        editor = false;
        enable = false;
      };
      timeout = 5;
    };
    lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
      bootCounting.initialTries = 3;
    };
    tmp.cleanOnBoot = true;
  };
  environment.systemPackages = [ pkgs.sbctl ];
  services.fstrim.enable = true;
  zramSwap.enable = true;
  systemd.sleep.settings.Sleep.HibernateDelaySec = "30min";
}
