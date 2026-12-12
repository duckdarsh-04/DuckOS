{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.duckos.apps.comms.enable = lib.mkEnableOption "communication apps";
  config = lib.mkIf config.duckos.apps.comms.enable {
    home.packages = with pkgs; [
      discord
      localsend
      telegram-desktop
      zapzap
    ];
  };
}
