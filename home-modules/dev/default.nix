{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    ./rust.nix
    ./python.nix
    ./java.nix
    ./godot.nix
    ./c.nix
    ./node.nix
    ./git.nix
    ./typst.nix
  ];

  rust.enable = lib.mkDefault false;
  python.enable = lib.mkDefault false;
  java.enable = lib.mkDefault false;
  godot.enable = lib.mkDefault false;
  c.enable = lib.mkDefault false;
  git.enable = lib.mkDefault false;
  node.enable = lib.mkDefault false;
  typst.enable = lib.mkDefault false;
}
