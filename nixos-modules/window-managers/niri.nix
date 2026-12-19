{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    niri.enable = lib.mkEnableOption "Enable Niri Tiling Manager";
  };

  config = lib.mkIf config.niri.enable {
    programs.niri = {
      enable = true;
    };
  };

}
