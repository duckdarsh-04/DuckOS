{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.duckos.apps.media.enable = lib.mkEnableOption "media apps";
  config = lib.mkIf config.duckos.apps.media.enable {
    home.packages = with pkgs; [
      audacity
      cava
      davinci-resolve
      fladder
      jellyfin-desktop
      obs-studio
      vlc
    ];
  };
}
