{ inputs, config, lib, pkgs, ... }:

{
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = [ "gtk" ];
  };

  environment.systemPackages = with pkgs; [
    # Theme
    orchis-theme
    kdePackages.breeze

    # Icon & Cursor
    papirus-icon-theme
    bibata-cursors

    # Config
    nwg-look
    kdePackages.qt6ct
  ];

  environment.sessionVariables = {
    QT_QPA_PLATFORMTHEME = "qt6ct";
  };
}
