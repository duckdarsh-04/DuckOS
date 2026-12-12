{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.duckos.packages.hardware.enable = lib.mkEnableOption "hardware system packages";
  config = lib.mkIf config.duckos.packages.hardware.enable {
    environment.systemPackages = with pkgs; [
      lshw
      lm_sensors
      ntfs3g
      btrfs-progs # only install if using btrfs.
    ];
  };
}
