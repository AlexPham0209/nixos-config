{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    spotify.enable = lib.mkEnableOption "Enable Spotify";
  };

  config = lib.mkIf config.spotify.enable {
    home.packages = with pkgs; [
      spotify
    ];
  };
}
