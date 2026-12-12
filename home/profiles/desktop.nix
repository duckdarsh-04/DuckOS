{
  config,
  pkgs,
  pkgs-unstable,
  username,
  gitName,
  gitEmail,
  lib,
  ...
}:
{
  imports = [
    ../modules/dotfiles/bash.nix
    ../modules/dotfiles/kitty.nix
    ../modules/dotfiles/htop.nix
    ../modules/dotfiles/waybar.nix
    ../modules/dotfiles/rofi.nix
    ../modules/dotfiles/ranger.nix
    ../modules/dotfiles/swaync.nix
    ../modules/dotfiles/hyprlock.nix
    ../modules/dotfiles/hypridle.nix
    ../modules/dotfiles/xdg.nix
    ../modules/dotfiles/cava.nix
    #../modules/dotfiles/obsidian.nix
    ../modules/dotfiles/hyprland/default.nix
    ../modules/groups
  ];

  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "24.11";
  home.packages =
    (with pkgs; [

    ])

    ++ (with pkgs-unstable; [
      obsidian
    ]);

  duckos.apps = {
    session.enable = lib.mkDefault true;
    comms.enable = lib.mkDefault true;
    media.enable = lib.mkDefault true;
    general.enable = lib.mkDefault true;
  };

  programs.home-manager.enable = true;
  programs.starship.enable = true;
  programs.keychain = {
    enable = true;
    keys = [ "id_ed25519" ];
  };
  services.dark-send.enable = true;

  stylix.targets.gtk.enable = true;
  stylix.targets.qt.enable = true;
  stylix.targets.gnome.enable = true;
  gtk.gtk3.extraConfig.gtk-application-prefer-dark-theme = 1;
  gtk.gtk4.extraConfig.gtk-application-prefer-dark-theme = 1;
}
