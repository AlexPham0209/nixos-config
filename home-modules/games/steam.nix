{ config, lib, inputs, pkgs, ... }: {
  imports = [
    ./rust.nix
  ];

  rust.enable = lib.mkDefault true;
}