{
  config,
  osConfig,
  pkgs,
  inputs,
  ...
}:
{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  imports = [
    ./home-modules
  ];

  home.username = "alex";
  home.homeDirectory = "/home/alex";

  # Development Tools
  c.enable = true;
  git.enable = true;
  godot.enable = true;
  java.enable = true;
  node.enable = true;
  python.enable = true;
  rust.enable = true;
  typst.enable = true;

  # Art
  blender.enable = false;

  # Editors
  idea.enable = true;
  neovim.enable = true;
  vscode.enable = true;

  # Games
  celeste.enable = true;
  minecraft.enable = true;

  # Internet
  discord.enable = true;
  firefox.enable = true;
  spotify.enable = true;

  # Terminal
  bash.enable = true;
  nushell.enable = true;
  kitty.enable = true;
  alacritty.enable = false;
  yazi.enable = true;
  zoxide.enable = true;
  tmux.enable = true;

  # Window Managers
  hyprland.enable = osConfig.hyprland.enable;

  programs.home-manager.enable = true;
  home.stateVersion = "26.05";
}
