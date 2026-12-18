{ inputs, config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    waybar
    rofi
    awww
    dunst
    grim
    slurp
    cliphist
    wl-clipboard
  ];

  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;
}
