{ config, pkgs, inputs, ... }: {
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "alex";
  home.homeDirectory = "/home/alex";

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = with pkgs; [
    jetbrains.idea
    (pkgs.writeShellScriptBin "my-hello" ''
      echo "Hello, ${config.home.username}!"
    '')
  ];

  home.file = {

  };

  # Bash configurations
  programs.bash.enable = true;
  home.sessionVariables = {
    EDITOR = "emacs";
  };

  # Programs
  blender.enable = true;
  godot.enable = true;

  programs.home-manager.enable = true;
  home.stateVersion = "26.05"; 
}
