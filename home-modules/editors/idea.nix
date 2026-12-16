{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    idea.enable = lib.mkEnableOption "Enable Intellij IDE";
  };

  config = lib.mkIf config.idea.enable {
    home.packages = with pkgs; [
      jetbrains.idea
    ];
  };
}
