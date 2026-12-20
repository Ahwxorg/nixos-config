{ pkgs, ... }:
{
  services.smartd = {
    enable = true;
    autodetect = true;
  };
  hardware.logitech.wireless = {
    enable = true;
  };
  programs.solaar.enable = true;
}
