{ inputs, config, lib, pkgs, ... }:

{
  imports = [ ./noctalia.nix ];
 
  programs.niri.enable = true;
 
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = [ "gtk" ];
  };
 
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  systemd.user.services.niri.enableDefaultPath = false;
  services.hyprpolkitagent.enable = true;
  security.polkit.enable = true;
 
  environment.systemPackages = with pkgs; [
    xwayland-satellite
    qt5.qtwayland
    qt6.qtwayland
  ];
}
