{ config, lib, inputs, pkgs, ... }: {
  options = {
    java.enable = lib.mkEnableOption "Enable Java";
  };

  config = lib.mkIf config.java.enable {
    home.packages = with pkgs; [
      gradle
      jdk
    ];
  };
}