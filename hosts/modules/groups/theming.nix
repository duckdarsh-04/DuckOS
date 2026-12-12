{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.duckos.packages.theming.enable = lib.mkEnableOption "theming system packages";
  config = lib.mkIf config.duckos.packages.theming.enable {
    environment.systemPackages = with pkgs; [
      base16-schemes
    ];
  };
}
