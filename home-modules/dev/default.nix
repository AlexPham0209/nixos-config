{ config, lib, inputs, pkgs, ... }: {
  imports = [
    ./rust.nix
    ./python.nix
    ./java.nix
    ./godot.nix
    ./c.nix
  ];

  rust.enable = lib.mkDefault true;
  python.enable = lib.mkDefault true;
  java.enable = lib.mkDefault true;
  godot.enable = lib.mkDefault true;
  c.enable = lib.mkDefault true;
}