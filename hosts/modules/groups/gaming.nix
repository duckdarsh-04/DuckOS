{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.duckos.packages.gaming.enable = lib.mkEnableOption "gaming system packages";
  config = lib.mkIf config.duckos.packages.gaming.enable {
    programs.gamemode.enable = true;
    programs.steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
    };
    programs.gamescope = {
      enable = true;
      capSysNice = true;
    };
    environment.systemPackages = with pkgs; [
      heroic
      lutris
      protonplus
      protonup-qt
      vulkan-loader
      vulkan-tools
      mangohud
      wine
    ];
  };
}
