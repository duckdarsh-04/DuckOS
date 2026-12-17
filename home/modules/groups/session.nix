{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.duckos.apps.session.enable = lib.mkEnableOption "desktop session apps";
  config = lib.mkIf config.duckos.apps.session.enable {
    programs.hyprshot = {
      enable = true;
      saveLocation = "$HOME/pictures/screenshots";
    };

    services.swayosd.enable = true;

    home.packages = with pkgs; [
      brightnessctl
      cliphist
      hypridle
      hyprshot
      imv
      kitty
      kitty-themes
      libnotify
      nwg-clipman
      pavucontrol
      rofi
      swaybg
      swaynotificationcenter
      waybar
      awww
      wl-clip-persist
      wl-clipboard
      wlogout
      keepassxc
      quickshell
    ];
  };
}
