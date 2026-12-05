{ pkgs, lib, ... }:
{
  services = {
    printing = {
      enable = true;
      drivers = [
        pkgs.cups-filters
        pkgs.cups-browsed
        pkgs.hplipWithPlugin
        pkgs.gutenprint
        # pkgs.gutenprintBin
        pkgs.brlaser
        # pkgs.brgenml1lpr
        # pkgs.brgenml1cupswrapper
        pkgs.epson-escpr2
        pkgs.epson-escpr
      ];
    };

    avahi = {
      enable = lib.mkForce true;
      nssmdns4 = true;
      openFirewall = true;
    };

    ipp-usb.enable = true;
  };
}
