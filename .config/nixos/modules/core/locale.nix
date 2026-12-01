{ pkgs, ... }:

{
  time.timeZone = "America/Bogota";
  console = {
    enable = true;
    useXkbConfig = true;
    font = "ter-v24n";
    packages = [ pkgs.terminus_font ];
  };
}
