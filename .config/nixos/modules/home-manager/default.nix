{
  mainUser,
  zen-browser,
  ...
}:

{
  home-manager = {
    users.${mainUser} = {
      imports = [
        ./packages.nix
        ./links.nix
        ./desktop.nix
        ./services.nix
        ./ssh.nix
      ];
      programs.home-manager.enable = true;
      home = {
        username = mainUser;
        homeDirectory = "/home/${mainUser}";
        stateVersion = "25.05";
      };
    };
    extraSpecialArgs = { inherit mainUser zen-browser; };
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
  };
}
