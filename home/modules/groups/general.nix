# home/modules/groups/general.nix
{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.duckos.apps.general.enable = lib.mkEnableOption "general desktop apps";

  config = lib.mkIf config.duckos.apps.general.enable {
    home.packages = with pkgs; [
      brave
      evince
      keepassxc
      onlyoffice-desktopeditors
      proton-vpn
    ];
  };
}
