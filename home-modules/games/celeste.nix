{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    celeste.enable = lib.mkEnableOption "Enable Modded Celeste Setup";
  };

  config = lib.mkIf config.celeste.enable {
    home.packages = with pkgs; [
      (olympus.override {
        celesteWrapper = "steam-run";
      })
    ];
  };
}
