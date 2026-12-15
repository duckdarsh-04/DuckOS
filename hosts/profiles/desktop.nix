# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).
{
  config,
  pkgs,
  pkgs-unstable,
  inputs,
  lib,
  username,
  gitName,
  gitEmail,
  ...
}:
{
  imports = [
    (inputs.duckos-personal + "/hardware/hardware-desktop.nix")
    ../modules/nvidia.nix
    ../modules/fonts.nix
    ../modules/stylix.nix
    ../modules/groups
    ../modules/core/virtualization/libvirt.nix
    ../modules/core/security/sops.nix
  ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 5;
  boot.kernelPackages = pkgs.linuxPackages_xanmod;
  boot.tmp.useTmpfs = true;
  systemd.services.NetworkManager-wait-online.enable = false;
  #zramSwap enabled
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 40;
  };

  services.scx = {
    enable = true;
    scheduler = "scx_lavd";
  };

  networking.hostName = "nixos"; # Define your hostname.
  #networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant

  # Enable networking
  networking.networkmanager.enable = true;
  networking.resolvconf.enable = true;
  networking.extraHosts = ''
    0.0.0.0 paradise-s1.battleye.com
    0.0.0.0 test-s1.battleye.com
    0.0.0.0 paradiseenhanced-s1.battleye.com
  '';

  # Set your time zone.
  services.automatic-timezoned.enable = true;
  # Select internationalisation properties.
  i18n.defaultLocale = "en_IN";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_IN";
    LC_IDENTIFICATION = "en_IN";
    LC_MEASUREMENT = "en_IN";
    LC_MONETARY = "en_IN";
    LC_NAME = "en_IN";
    LC_NUMERIC = "en_IN";
    LC_PAPER = "en_IN";
    LC_TELEPHONE = "en_IN";
    LC_TIME = "en_IN";
  };

  #hyprlock
  security.pam.services.hyprlock = { };
  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    #If you want to use JACK applications, uncomment this
    #jack.enable = true;
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  users.users.${username} = {
    isNormalUser = true;
    description = username;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    hashedPasswordFile = config.sops.secrets."${username}-password".path;
  };

  #sops
  nix.settings.secret-key-files = [ config.sops.secrets."cache-priv-key".path ];
  #home-manager config
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.backupFileExtension = "hm.bk.duck";
  home-manager.overwriteBackup = true;
  home-manager.users.${username} = import ../../home/profiles/desktop.nix;
  home-manager.sharedModules = [ inputs.dark-send.homeManagerModules.default ];
  home-manager.extraSpecialArgs = {
    inherit
      pkgs-unstable
      username
      gitName
      gitEmail
      ;
  };

  duckos.packages = {
    desktop.enable = lib.mkDefault true;
    base.enable = lib.mkDefault true;
    network.enable = lib.mkDefault true;
    hardware.enable = lib.mkDefault true;
    dev.enable = lib.mkDefault true;
    gaming.enable = lib.mkDefault true;
    theming.enable = lib.mkDefault true;
  };

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages =
    (with pkgs; [
      proton-vpn
      weechat
      evince
      sddm-astronaut
      appimage-run
      obs-studio
      davinci-resolve

      bibata-cursors
      papirus-icon-theme
    ])
    ++ (with pkgs-unstable; [

    ]);

  #permitted Insecure Packages
  #nixpkgs.config.permittedInsecurePackages = [
  #];

  #sshd
  services.openssh.enable = false;
  # Open ports in the firewall.
  #networking.firewall.allowedTCPPorts = [ 8080 ];
  #networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  networking.firewall.enable = true;

  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.11"; # Did you read the comment?
}
