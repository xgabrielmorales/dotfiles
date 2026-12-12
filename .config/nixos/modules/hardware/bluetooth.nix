_:

{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
    settings = {
      General = {
        Experimental = true;
        DiscoverableTimeout = 0;
        Discoverable = false;
      };
    };
  };
}
