{ inputs, config, lib, pkgs, ... }:

{
  imports = [
    # ./languages/python.nix

    ./programs/entertainment.nix
    ./programs/productivity.nix
  ];
}
