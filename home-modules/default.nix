{ config, lib, inputs, pkgs, ... }: {
  imports = [
    ./discord.nix
    ./spotify.nix
    ./art
    ./dev
    ./games
    ./editors
  ];

  discord.enable = lib.mkDefault true;
  spotify.enable = lib.mkDefault true;
}