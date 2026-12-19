{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    hyprland.enable = lib.mkEnableOption "Enable Hyprland Tiling Manager";
  };

  config = lib.mkIf config.hyprland.enable {
    programs.hyprland = {
      enable = true;
      withUWSM = true;
      xwayland.enable = true;
    };

    environment.systemPackages = with pkgs; [
      waybar
      waypaper
      hyprlauncher
      awww
      ashell
      mpvpaper
    ];

    # Screen sharing
    xdg.portal = {
      enable = true;
      extraPortals = with pkgs; [ xdg-desktop-portal-hyprland ];
    };
  };

}
