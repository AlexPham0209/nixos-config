{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    alacritty.enable = lib.mkEnableOption "Enable Alacritty";
  };

  config = lib.mkIf config.alacritty.enable {
    programs.alacritty = {
      enable = true;

      settings = {
        font.normal.family = "JetBrains Mono";
        bell = {
          duration = 500;
          animation = "Ease";
          color = "#777777";
        };
        cursor.style = {
          shape = "Beam";
          blinking = "On";
        };
        font.size = 12.0;
      };
    };
  };
}
