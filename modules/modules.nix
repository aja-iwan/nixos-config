{ inputs, config, lib, pkgs, ... }:

{
  imports = [
    ./cores/hardware.nix
    ./cores/software.nix
    ./cores/systems.nix

    ./desktops/theme.nix
    ./desktops/login.nix
    ./desktops/hyprland.nix
    # ./desktops/niri.nix
  ];
}
