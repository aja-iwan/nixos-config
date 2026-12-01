{ inputs, config, lib, pkgs, ... }:

{
  imports = [ ./quickshell.nix ];

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };
  
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.hyprland.default = [ "hyprland" "gtk" ];
  };
  
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  security.pam.services.quickshell = {};
  security.polkit.enable = true;
  
  environment.systemPackages = with pkgs; [
    hyprpolkitagent
    hyprsunset
    hypridle
    qt5.qtwayland
    qt6.qtwayland
  ];
}
