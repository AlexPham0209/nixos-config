{ config, lib, inputs, pkgs, ... }: {
  imports = [
    ./git.nix
    ./godot.nix
    ./blender.nix
    ./celeste.nix
    ./discord.nix
    ./spotify.nix
    ./minecraft.nix
  ];

  git.enable = lib.mkDefault true;
  blender.enable = lib.mkDefault true;
  godot.enable = lib.mkDefault true;
  celeste.enable = lib.mkDefault true;
  discord.enable = lib.mkDefault true;
  spotify.enable = lib.mkDefault true;
  minecraft.enable = lib.mkDefault true;
}