{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    ./internet
    ./art
    ./dev
    ./games
    ./editors
    ./terminal
    ./window-managers
  ];
}
