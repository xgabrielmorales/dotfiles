{ mainUser, ... }:

{
  services.openssh = {
    enable = true;
    openFirewall = false;
    authorizedKeysInHomedir = false;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  users.users.${mainUser}.openssh.authorizedKeys.keys = [
    ''from="10.10.10.0/23" ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIP11Z5NLmFk0jEj9cS+ceq4xsxJL0AbVx0km903ZQNOD''
  ];

  # ssh only reachable through my homelab wireguard tunnel
  networking.firewall.interfaces.homelab.allowedTCPPorts = [ 22 ];
}
