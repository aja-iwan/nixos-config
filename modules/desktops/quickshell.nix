{ inputs, config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    quickshell
    rofi
    grim
    slurp
  ];

  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;
}
