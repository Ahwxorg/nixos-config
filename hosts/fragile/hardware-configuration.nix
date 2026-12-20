{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:

{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  services.hardware.openrgb = {
    enable = true;
    package = pkgs.openrgb-with-all-plugins;
  };

  hardware = {
    asahi = {
      enable = true;
      avd.enable = true;
      avd.vaapi-support = true;
      avd.codecs = [ "all" ];
      setupAsahiSound = true;
      peripheralFirmwareDirectory = ./firmware;
    };
  };

  # really stupid way to make things work after suspend
  systemd.services.reinit-asahi-after-suspend = {
    description = "unfuck various hardware items by reinitialising drivers";
    wantedBy = [ "post-resume.target" ];
    after = [ "post-resume.target" ];
    script = ''
      modprobe -r hci_bcm4377 && modprobe hci_bcm4377 # unfuck bluetooth
      modprobe -r tps6598x tps6598x_core && modprobe tps6598x # unfuck usb
    '';
    serviceConfig.Type = "oneshot";
  };

  boot = {
    kernelParams = [
      "appledrm.show_notch=1"
      "appledrm.hdmi_audio=1"
      "hid_apple.swap_fn_leftctrl=1"
      "hid_apple.swap_opt_cmd=1"
    ];
    # initrd.systemd.enable = true; # required by lz4 in zram
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = false;
    };
    kernel.sysctl."vm.mmap_rnd_bits" = 18;
  };

  boot.initrd.availableKernelModules = [
    "usb_storage"
    "sdhci_pci"
  ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ ];
  boot.extraModulePackages = [ ];

  fileSystems."/" = {
    device = "/dev/mapper/crypt";
    fsType = "btrfs";
    options = [ "subvol=root" ];
  };

  boot.initrd.luks.devices."crypt".device = "/dev/disk/by-uuid/e482f2ab-7be3-48be-bb49-cc2661dd5eb6";

  fileSystems."/home" = {
    device = "/dev/mapper/crypt";
    fsType = "btrfs";
    options = [ "subvol=home" ];
  };

  fileSystems."/nix" = {
    device = "/dev/mapper/crypt";
    fsType = "btrfs";
    options = [ "subvol=nix" ];
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/F9B2-1EF8";
    fsType = "vfat";
    options = [
      "fmask=0022"
      "dmask=0022"
    ];
  };

  #fileSystems."/boot" =
  #  { device = "/boot";
  #    fsType = "none";
  #    options = [ "bind" ];
  #  };

  swapDevices = [
    {
      device = "/dev/disk/by-partuuid/be63ceb8-28b4-4b21-8238-3f7fe9b1991a";
      randomEncryption.enable = true;
    }
  ];

  nixpkgs.hostPlatform = lib.mkDefault "aarch64-linux";
}
