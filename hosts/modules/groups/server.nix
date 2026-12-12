{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.duckos.packages.server.enable = lib.mkEnableOption "server system packages";
  config = lib.mkIf config.duckos.packages.server.enable {
    environment.systemPackages = with pkgs; [
      docker-compose
      ethtool
      iptables
      openssl
      openvpn
      python3Packages.aiohttp
      python3Packages.beautifulsoup4
      python3Packages.pyperclip
      python3Packages.pyxdg
      smartmontools
      sshguard
      starship
      virtualenv
      w3m
      xclip
      zoxide
    ];
  };
}
