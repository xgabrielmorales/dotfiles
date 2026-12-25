{
  config,
  mainUser,
  pkgs,
  ...
}:

{
  sops.secrets."users/${mainUser}/password".neededForUsers = true;

  security = {
    sudo.enable = false;
    run0 = {
      enable = true;
      sudo-shim.enable = true;
    };
  };

  users = {
    mutableUsers = false;
    groups = {
      ${mainUser} = {
        name = mainUser;
        gid = 1000;
      };
    };
    users = {
      root.hashedPassword = "!";
      ${mainUser} = {
        isNormalUser = true;
        home = "/home/${mainUser}";
        uid = 1000;
        group = mainUser;
        extraGroups = [ "wheel" ];
        hashedPasswordFile = config.sops.secrets."users/${mainUser}/password".path;
        shell = pkgs.zsh;
        ignoreShellProgramCheck = true;
      };
    };
  };
}
