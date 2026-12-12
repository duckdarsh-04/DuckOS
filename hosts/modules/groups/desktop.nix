{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.duckos.packages.desktop.enable = lib.mkEnableOption "desktop session";
  config = lib.mkIf config.duckos.packages.desktop.enable {
    programs.hyprland.enable = true;
    programs.xwayland.enable = true;
    services.tailscale.enable = true;
    services.tumbler.enable = true;
    services.xserver.enable = true;
    programs.thunar = {
      enable = true;
      plugins = with pkgs; [
        thunar-archive-plugin
        thunar-volman
        thunar-media-tags-plugin

      ];
    };
    services.displayManager = {
      defaultSession = "hyprland";
      sddm = {
        enable = true;
        theme = "sddm-astronaut-theme";
        wayland.enable = true;
        extraPackages = with pkgs.qt6; [
          qtbase
          qttools
          qtmultimedia
        ];
      };
    };
    environment.systemPackages = with pkgs; [
      sddm-astronaut
      appimage-run
    ];
  };
}
