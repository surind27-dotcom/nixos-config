{
  description = "NixOS configuration with zapret-discord-youtube, driftwm and home-manager";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    zapret-discord-youtube.url = "github:kartavkun/zapret-discord-youtube";
    umbriel.url = "github:noctalia-dev/umbriel";
    xdg-desktop-portal-umbriel.url = "github:noctalia-dev/xdg-desktop-portal-umbriel";
    luciole.url = "github:noctalia-dev/luciole";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zapret-discord-youtube.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, zapret-discord-youtube, umbriel,xdg-desktop-portal-umbriel,luciole, home-manager, ...}: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix


        # zapret
        zapret-discord-youtube.nixosModules.withTestTools
        {
          services.zapret-discord-youtube = {
            enable = true;
            configName = "general (ALT14)";
            gameFilter = "all";
            youtubeWs = "ws-disorder";
            ipv6 = true;
            listGeneral = [ "gnu.org" "discord.com" "telegram.org" "guix.gnu.org" "distrowatch.com" "rutracker.org" "codeberg.org"];
            listExclude = [ "ubisoft.com" "origin.com" ];
            ipsetAll = [ "192.168.1.0/24" "10.0.0.1" ];
            ipsetExclude = [ "203.0.113.0/24" ];
          };
        }

        # home-manager
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.danil = import ./home.nix;
          home-manager.backupFileExtension = "backup";
        }
        #umbriel
        umbriel.nixosModules.default{
        programs.umbriel ={
        enable = true;
        portalPackage = xdg-desktop-portal-umbriel.packages.x86_64-linux.default; 
        };
        }
        luciole.nixosModules.default{
        programs.luciole.enable = true;}
      ];
    };
  };
}
