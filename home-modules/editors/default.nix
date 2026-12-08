{ config, lib, inputs, pkgs, ... }: {
  imports = [
    ./vscode.nix
    ./neovim.nix
    ./idea.nix
  ];

  vscode.enable = lib.mkDefault true;
  neovim.enable = lib.mkDefault true;
  neovim.nvf.enable = lib.mkDefault true;
  idea.enable = lib.mkDefault true;
}