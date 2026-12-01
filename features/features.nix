{ inputs, config, lib, pkgs, ... }:

{
  imports = [
    ./languages/kotlin.nix
    ./languages/python.nix
    ./languages/rust.nix

    ./programs/entertainment.nix
    ./programs/productivity.nix
  ];
}
