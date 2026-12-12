{ pkgs, ... }:
{

  environment.systemPackages = with pkgs; [
    atuin
    btop
    eza
    htop
    lm_sensors
    wget
    curl
    file
    unzip
  ];
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  programs.nh = {
    enable = true;
    flake = "path:/etc/nixos";
  };

  programs.nix-index.enable = true;
  programs.command-not-found.enable = false;
}
