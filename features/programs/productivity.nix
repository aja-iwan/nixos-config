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
    cmus
    mpv
    #gimp
  ];

  programs.obs-studio = {
    enable = true;
    # package = (pkgs.obs-studio.override { cudaSupport = true; });
    # enableVirtualCamera = true;
    plugins = with pkgs.obs-studio-plugins; [
      wlrobs
      obs-pipewire-audio-capture
      # obs-backgroundremoval
      # obs-gstreamer
      # obs-vkcapture
      # obs-vaapi
    ];
  };
}
