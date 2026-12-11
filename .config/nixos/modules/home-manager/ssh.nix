_:

{
  home.file.".ssh/Personal/IdentityFiles/id_ed25519.pub".text =
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIP11Z5NLmFk0jEj9cS+ceq4xsxJL0AbVx0km903ZQNOD";

  home.file.".ssh/Work/IdentityFiles/id_ed25519.pub".text =
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMy+wE/S8usklBYyJfqP4r6XBtXqclqauB5P6Ruih2Zf";

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    includes = [ "Work/config" ];
    matchBlocks = {
      github-work = {
        hostname = "github.com";
        user = "git";
        identityFile = "~/.ssh/Work/IdentityFiles/id_ed25519.pub";
        identitiesOnly = true;
      };
      github-personal = {
        hostname = "github.com";
        user = "git";
        identityFile = "~/.ssh/Personal/IdentityFiles/id_ed25519.pub";
        identitiesOnly = true;
      };
      git-server-personal = {
        hostname = "ssh.xgabrielmorales.com";
        user = "git";
        port = 2222;
        identityFile = "~/.ssh/Personal/IdentityFiles/id_ed25519.pub";
        identitiesOnly = true;
      };
      xgm = {
        hostname = "10.10.11.3";
        user = "xgm";
        identityFile = "~/.ssh/Personal/IdentityFiles/id_ed25519.pub";
      };
      xgm-work = {
        hostname = "10.10.11.2";
        user = "xgm-work";
        identityFile = "~/.ssh/Personal/IdentityFiles/id_ed25519.pub";
      };
      xgm-hm = {
        hostname = "10.10.10.3";
        user = "xgm-hm";
        identityFile = "~/.ssh/Personal/IdentityFiles/id_ed25519.pub";
      };
      xgm-hw = {
        hostname = "10.10.10.2";
        user = "xgm-hw";
        identityFile = "~/.ssh/Personal/IdentityFiles/id_ed25519.pub";
      };
    };
  };
}
