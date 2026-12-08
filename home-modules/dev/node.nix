{ config, lib, inputs, pkgs, ... }: {
  options = {
    node.enable = lib.mkEnableOption "Enable NodeJS";
  };

  config = lib.mkIf config.node.enable {
    home.packages = with pkgs; [
      nodejs
    ];
  };
}