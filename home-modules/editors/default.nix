{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    ./vscode.nix
    ./neovim.nix
    ./idea.nix
  ];

  vscode.enable = lib.mkDefault false;
  neovim.enable = lib.mkDefault false;
  idea.enable = lib.mkDefault false;
}
