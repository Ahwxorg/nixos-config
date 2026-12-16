{
  description = "liv's Nix configuration";

  inputs = {
    home-manager.url = "github:nix-community/home-manager/release-26.11";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    nur.url = "github:nix-community/NUR";
    nixos-hardware.url = "github:nixos/nixos-hardware";
    nixvim.url = "github:ahwxorg/nixvim-config";
    sops-nix.url = "github:Mic92/sops-nix";
    disko.url = "github:nix-community/disko/latest";
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    oisd.url = "https://big.oisd.nl/domainswild";
    oisd.flake = false;
    nixocaine.url = "https://git.madhouse-project.org/iocaine/nixocaine/archive/stable.tar.gz";
    ai-robots-txt.url = "github:ai-robots-txt/ai.robots.txt";
    ai-robots-txt.flake = false;
    iamb.url = "github:ulyssa/iamb/latest";
    apple-silicon-support.url = "github:nix-community/nixos-apple-silicon";
    # steam-asahi.url = "github:sm-idk/steam-asahi";
    nixos-muvm-steam.url = "github:dramforever/nixos-muvm-steam";
    sable.url = "git+https://git.sable.moe/SableClient/sable-next";

    # darwin
    homebrew-core.url = "github:homebrew/homebrew-core";
    homebrew-core.flake = false;
    homebrew-cask.url = "github:homebrew/homebrew-cask";
    homebrew-cask.flake = false;
    nix-darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
    skhd-zig.url = "github:sebb3/skhd-zig.nix";
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      nix-darwin,
      ...
    }@inputs:
    let
      overlays = import ./overlays/default.nix;
      username = "liv";
      lib = nixpkgs.lib;
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
      };
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
      };
    in
    {
      overlays.default = overlays.addition;
      nixosConfigurations = {
        sakura = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            (import ./hosts/sakura)
          ];
          specialArgs = {
            host = "sakura";
            system = "x86_64-linux";
            battery = "BAT1";
            inherit
              self
              inputs
              username
              pkgs-unstable
              ;
          };
        };
        yoshino = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            (import ./hosts/yoshino)
          ];
          specialArgs = {
            host = "yoshino";
            system = "x86_64-linux";
            battery = "";
            inherit
              self
              inputs
              username
              pkgs-unstable
              ;
          };
        };
        ichiyo = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            (import ./hosts/ichiyo)
          ];
          specialArgs = {
            host = "ichiyo";
            system = "x86_64-linux";
            battery = "BAT1";
            inherit
              self
              inputs
              username
              pkgs-unstable
              ;
          };
        };
        lily = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            (import ./hosts/lily)
          ];
          specialArgs = {
            host = "lily";
            system = "x86_64-linux";
            battery = "";
            inherit
              self
              inputs
              username
              pkgs-unstable
              ;
          };
        };
        zinnia = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            (import ./hosts/zinnia)
          ];
          specialArgs = {
            host = "zinnia";
            system = "x86_64-linux";
            battery = "BAT0";
            inherit
              self
              inputs
              username
              pkgs-unstable
              ;
          };
        };
        posy = nixpkgs.lib.nixosSystem {
          system = "aarch64-linux";
          modules = [
            (import ./hosts/posy)
          ];
          specialArgs = {
            host = "posy";
            system = "aarch64-linux";
            battery = "";
            inherit
              self
              inputs
              username
              pkgs-unstable
              ;
          };
        };
        iris = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            (import ./hosts/iris)
          ];
          specialArgs = {
            host = "iris";
            system = "x86_64-linux";
            battery = "";
            inherit
              self
              inputs
              username
              pkgs-unstable
              ;
          };
        };
        imilia = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            (import ./hosts/imilia)
          ];
          specialArgs = {
            host = "imilia";
            system = "x86_64-linux";
            battery = "BAT0";
            inherit
              self
              inputs
              username
              pkgs-unstable
              ;
          };
        };
        april = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            (import ./hosts/april)
          ];
          specialArgs = {
            host = "april";
            system = "x86_64-linux";
            battery = "BAT0";
            inherit
              self
              inputs
              username
              pkgs-unstable
              ;
          };
        };
        fragile = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            (import ./hosts/fragile)
          ];
          specialArgs = {
            host = "fragile";
            system = "aarch64-linux";
            battery = "macsmc-battery";
            inherit
              self
              inputs
              username
              pkgs-unstable
              ;
          };
        };
        flora = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            (import ./hosts/flora)
          ];
          specialArgs = {
            host = "flora";
            system = "x86_64-linux";
            battery = "";
            inherit
              self
              inputs
              username
              pkgs-unstable
              ;
          };
        };
        primrose = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            (import ./hosts/primrose)
          ];
          specialArgs = {
            host = "primrose";
            system = "x86_64-linux";
            battery = "BAT0";
            inherit
              self
              inputs
              username
              pkgs-unstable
              ;
          };
        };
        adaisy = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            (import ./hosts/adaisy)
          ];
          specialArgs = {
            host = "adaisy";
            system = "x86_64-linux";
            battery = "BAT0";
            inherit
              self
              inputs
              username
              pkgs-unstable
              ;
          };
        };
      };
    };
}
