{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.duckos.packages.dev.enable = lib.mkEnableOption "dev system packages";
  config = lib.mkIf config.duckos.packages.dev.enable {
    environment.systemPackages = with pkgs; [
      cmake
      hugo
      nodejs_22
      cargo
      gcc
      gnumake
      tree-sitter
      alejandra
      lazygit
    ];
  };
}
