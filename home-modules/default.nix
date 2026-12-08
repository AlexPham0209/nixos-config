{ config, lib, inputs, pkgs, ... }: {
  imports = [
    ./git.nix
    ./discord.nix
    ./spotify.nix
    ./art
    ./dev
    ./games
    ./editors
  ];

  git.enable = lib.mkDefault true;
  discord.enable = lib.mkDefault true;
  spotify.enable = lib.mkDefault true;
}