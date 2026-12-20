{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    minecraft.enable = lib.mkEnableOption "Enable Minecraft";
  };

  config = lib.mkIf config.minecraft.enable {
    home.packages = with pkgs; [
      prismlauncher
    ];
  };
}
