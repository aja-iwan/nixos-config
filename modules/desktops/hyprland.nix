{ inputs, config, lib, pkgs, ... }:

{
  imports = [ ./quickshell.nix ];

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  security.pam.services.hyprlock = {};
  programs.hyprlock.enable = true;
  security.polkit.enable = true;
  
  environment.systemPackages = with pkgs; [
    hyprpolkitagent
    hyprsunset
    hypridle
    qt5.qtwayland
    qt6.qtwayland
  ];
}
