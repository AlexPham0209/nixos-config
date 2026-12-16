{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    blender.enable = lib.mkEnableOption "Enable Blender";
  };

  config = lib.mkIf config.blender.enable {
    home.packages = with pkgs; [
      (blender.override {
        config.cudaSupport = true;
        config.rocmSupport = false;
      })
    ];
  };
}
