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
    settings = {
      github-work = {
        HostName = "github.com";
        User = "git";
        IdentityFile = "~/.ssh/Work/IdentityFiles/id_ed25519.pub";
        IdentitiesOnly = true;
      };
      github-personal = {
        HostName = "github.com";
        User = "git";
        IdentityFile = "~/.ssh/Personal/IdentityFiles/id_ed25519.pub";
        IdentitiesOnly = true;
      };
      git-server-personal = {
        HostName = "ssh.xgabrielmorales.com";
        User = "git";
        Port = 2222;
        IdentityFile = "~/.ssh/Personal/IdentityFiles/id_ed25519.pub";
        IdentitiesOnly = true;
      };
      xgm = {
        HostName = "10.10.11.5";
        User = "xgm";
        IdentityFile = "~/.ssh/Personal/IdentityFiles/id_ed25519.pub";
      };
      xgm-work = {
        HostName = "10.10.11.6";
        User = "xgm-work";
        IdentityFile = "~/.ssh/Personal/IdentityFiles/id_ed25519.pub";
      };
      xgm-hm = {
        HostName = "10.10.10.3";
        User = "xgm-hm";
        IdentityFile = "~/.ssh/Personal/IdentityFiles/id_ed25519.pub";
      };
      xgm-hw1 = {
        HostName = "10.10.10.37";
        User = "xgm-hw";
        IdentityFile = "~/.ssh/Personal/IdentityFiles/id_ed25519.pub";
      };
      "*" = {
        IdentitiesOnly = true;
      };
    };
  };
}
