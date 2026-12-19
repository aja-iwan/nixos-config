{ config, lib, pkgs, ... }:

{
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc
    zlib
    glib
    libx11
  ];

  environment.systemPackages = with pkgs; [
    kdePackages.kdenlive
    audacity
    inkscape
    #gimp
  ];
}
