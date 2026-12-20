{
  pkgs,
  inputs,
  lib,
  ...
}:

{
  imports = [
    ../../modules/core
    ./hardware-configuration.nix
    inputs.apple-silicon-support.nixosModules.apple-silicon-support
    ./../../modules/services/tailscale.nix
    ../../modules/core/sshfs.nix
    ./../../modules/services/mpd.nix
    ./../../modules/services/ivpn.nix
    # ./../../modules/services/automount.nix
    ./../../modules/services/keyd.nix
    ./../../modules/core/displaylink.nix
  ];

  environment = {
    systemPackages = [
      inputs.sable.packages.${pkgs.stdenv.system}.sable-desktop
      # inputs.steam-asahi.packages.${pkgs.stdenv.system}.muvm-steam
      inputs.nixos-muvm-steam.packages.${pkgs.stdenv.hostPlatform.system}.muvm-steam
      pkgs.asahi-bless
      pkgs.monero-gui
      pkgs.btrfs-progs
      pkgs.apfs-fuse
      pkgs.remmina
      pkgs.firefox
      pkgs.thunar
      pkgs.prismlauncher
      pkgs.zfs
      pkgs.widevine-cdm
      pkgs.vscodium
    ];
  };

  environment.variables.MOZ_GMP_PATH = [
    "${pkgs.widevine-cdm}/gmp-widevinecdm/system-installed"
  ];

  services.logind.settings.Login = {
    HandleLidSwitch = lib.mkForce "ignore";
  };

  liv = {
    laptop.enable = true;
    creative.enable = true;
    gui.enable = true;
    gnome.enable = true;
  };

  services = {
    # hardware.bolt.enable = true; # enable once Thunderbolt is supported
    zfs = {
      autoScrub.enable = true;
      autoScrub.interval = "weekly";
      trim.enable = true;
    };
  };

  networking.hostId = "89e280d1";

  system.stateVersion = "25.11"; # Did you read the comment?
}
