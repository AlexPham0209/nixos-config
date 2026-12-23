{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    typst.enable = lib.mkEnableOption "Enable Typst";
  };

  config = lib.mkIf config.typst.enable {
    home.packages = with pkgs; [
      typst
    ];
  };
}
