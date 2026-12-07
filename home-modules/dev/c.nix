{ config, lib, inputs, pkgs, ... }: {
  options = {
    c.enable = lib.mkEnableOption "Enable C/C++";
  };

  config = lib.mkIf config.c.enable {
    home.packages = with pkgs; [
      gcc
      cmake
      ninja
      clang-tools
    ];
  };
}