{ inputs, config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    waybar
    awww
    rofi
    grim
    slurp
    swaynotificationcenter
  ];

  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;
}
