{ inputs, config, lib, pkgs, ... }:

{
  users.users."iwan" = {
    isNormalUser = true;
    description = "iwan";
    extraGroups = [ "networkmanager" "wheel" "video" "render" "kvm" ];
    shell = pkgs.zsh;
    packages = with pkgs; [
      gcc
      curl
      wget
      perl
      cmake
      unzip
      sassc
      wmctrl
      gnumake
      fastfetch
      btop
    ];
  };

  environment.systemPackages = with pkgs; [
    orchis-theme
    papirus-icon-theme
    bibata-cursors
    nwg-look
    brave-origin
    nautilus
    kitty
    neovim
    yazi
    satty
    pavucontrol
    wl-clipboard
    tree-sitter
    ripgrep
    fzf
    fd
  ];
  
  programs.zsh.enable = true;
  programs.tmux.enable = true;
  programs.dconf.enable = true;
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  programs.nautilus-open-any-terminal = {
    enable = true;
    terminal = "kitty";
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];
  
  xdg.terminal-exec = {
    enable = true;
    settings = {
      default = [ "kitty.desktop" ];
    };
  };
}
