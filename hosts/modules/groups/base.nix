{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.duckos.packages.base.enable = lib.mkEnableOption "base system packages";
  config = lib.mkIf config.duckos.packages.base.enable {
    environment.systemPackages = with pkgs; [
      unrar-wrapper
      ripgrep
      fzf
      ncdu
      bc
      python3
      jq
    ];
  };
}
