{ config, lib, pkgs, ... }:
let
  configDir = "${config.home.homeDirectory}/nixos/config";
  dotFiles = [
    "hypr"
    "niri"
    "waybar"
    "rofi"
    "dunst"
    "scripts"
    "kitty"
    "tmux"
    "nvim"
    "yazi"
    "fastfetch"
    "noctalia"
    "kdeglobals"
  ];
in
{
  xdg.configFile = lib.genAttrs dotFiles (name: {
    source = config.lib.file.mkOutOfStoreSymlink "${configDir}/${name}";
  });

  programs.git = {
    enable = true;
    settings = {
      init.defaultBranch = "main";
      credential.helper = "store --file ~/.config/git/credentials";
      core.askpass = "";

      user = {
        name = "aja-iwan";
        email = "ajai84799@gmail.com";
      };
    };
  };

  programs.lazygit = {
    enable = true;
    settings = {
      os.editPreset = "nvim";
      refresher.refreshInterval = 2;
    };
  };
}
