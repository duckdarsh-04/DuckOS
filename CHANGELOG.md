# Changelog

## v0.2.0

### Features

- **system:** Added package groups with per-group enable options

- **system:** Enable groups from desktop and server profiles with mkDefault

- **gaming:** Added steam and other gaming related packages to the gaming group

- **desktop:** Added desktop related packages (hyprland, sddm and xserver) to the desktop group

- **core:** Added always-on core group.

- **home:** Added seven groups including cli, session, comms and others


### Fixes

- **server:** Fixed commonsyspkgs import and NH_FLAKE conflict

- **home:** Let home-manager overwrite its own backup files

- **system:** Stylix and home-manager conflicts have been fixed


### Maintenance

- **system:** Removed unused packages (ollama, neomutt, jdk11, hollywood, winetricks, busybox, progress)

- **home:** Removed duplicate and unused packages


### Refactoring

- **system:** Removed packages.nix and commonsyspkgs.nix

- **hardware:** Moved nvidia, power-profiles and peripheral settings into hardware

- **server:** Moved the server packages list into the server group

## v0.1.0

### Chore

- Added git-cliff changelog"


### Fixed

- NH environmental path


### Fixes

- Fixed hyprland.nix and made improvements


### Change

- Removed piper

