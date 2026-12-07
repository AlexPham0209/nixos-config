{ config, lib, inputs, pkgs, ... }: {
  options = {
    godot.enable = lib.mkEnableOption "Use Blender";
  };

  config = lib.mkIf config.godot.enable {
    home.packages = with pkgs; [
      godot
    ];
  };
}