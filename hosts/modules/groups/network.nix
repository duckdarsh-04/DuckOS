{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.duckos.packages.network.enable = lib.mkEnableOption "network system packages";

  config = lib.mkIf config.duckos.packages.network.enable {
    environment.systemPackages = with pkgs; [
      tcpdump
      dig
      nmap
    ];
  };
}
