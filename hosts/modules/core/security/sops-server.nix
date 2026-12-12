{ config, ... }:
{
  sops = {
    defaultSopsFile = ../../../../secrets/server.yaml;
    defaultSopsFormat = "yaml";
    age.keyFile = "/var/lib/sops-nix/key.txt";
    secrets."duckdarsh-password" = {
      neededForUsers = true;
    };
  };
}
