{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-26.05";
    nixpkgs-unstable.url = "nixpkgs/nixos-unstable";
    nvf.url = "github:notashelf/nvf";
    stylix.url = "github:danth/stylix/release-26.05";
    home-manager.url = "github:nix-community/home-manager/release-26.05";
    zen-browser.url = "github:0xc000022070/zen-browser-flake";
    dark-send.url = "github:duckdarsh-04/dark-send";
    sops-nix.url = "github:Mic92/sops-nix";
    synfetch.url = "github:SXSLVT/synfetch";
    duckos-personal = {
      url = "git+file:///etc/nixos/personal";
      flake = false;
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      nixpkgs-unstable,
      nvf,
      home-manager,
      ...
    }:
    let
      system = "x86_64-linux";
      personal = import "${inputs.duckos-personal}/personal.nix";
      username = personal.username;
      hostname = personal.hostname;
      hostnameServer = personal.hostnameServer;
      gitName = personal.gitName;
      gitEmail = personal.gitEmail;

      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };

      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };

      neovimConfiguration = nvf.lib.neovimConfiguration {
        inherit pkgs;
        modules = [ ./nvf.nix ];
      };
      neovimPkg = neovimConfiguration.neovim;
      desktopModules = [
        inputs.stylix.nixosModules.stylix
        inputs.nvf.nixosModules.default
        inputs.home-manager.nixosModules.default
        inputs.sops-nix.nixosModules.sops
        {
          config.environment.systemPackages = [
            neovimPkg
            inputs.zen-browser.packages.${system}.default
            inputs.synfetch.packages.${system}.default
          ];
        }
      ];

      serverModules = [
        ./hosts/profiles/server.nix
        inputs.nvf.nixosModules.default
        inputs.home-manager.nixosModules.default
        inputs.sops-nix.nixosModules.sops
        {
          environment.systemPackages = [
            neovimPkg
            inputs.synfetch.packages.${system}.default
          ];
        }
      ];
    in
    {
      formatter.${system} = pkgs.alejandra;
      packages.${system}.default = neovimPkg;

      lib.hostConfig =
        {
          personal,
          hardware,
          extraModules ? [ ],
        }:
        {
          specialArgs = {
            hostnameServer = personal.hostname;
            inherit inputs pkgs-unstable;
            inherit (personal)
              username
              hostname
              gitName
              gitEmail
              ;
          };
          modules = [
            ./hosts/profiles/${personal.profile}.nix
            hardware
          ]
          ++ (if personal.profile == "server" then serverModules else desktopModules)
          ++ extraModules;
        };

      lib.mkHost = args: nixpkgs.lib.nixosSystem ({ inherit system; } // self.lib.hostConfig args);

      nixosConfigurations = {
        ${hostname} = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = {
            inherit inputs;
            inherit pkgs-unstable;
            inherit username;
            inherit hostname;
            inherit gitName;
            inherit gitEmail;
          };
          modules = [
            ./hosts/profiles/desktop.nix
            (inputs.duckos-personal + "/hardware/hardware-desktop.nix")
          ]
          ++ desktopModules;
        };

        # Server
        ${hostnameServer} = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = {
            inherit inputs;
            inherit username;
            inherit hostnameServer;
            inherit gitName;
            inherit gitEmail;
          };
          modules = serverModules ++ [
            (inputs.duckos-personal + "/hardware/hardware-server.nix")
          ];
        };
      };
    };
}
