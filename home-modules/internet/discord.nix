{ config, lib, inputs, pkgs, ... }: {
  options = {
    discord.enable = lib.mkEnableOption "Enable Vesktop Setup";
  };

  config = lib.mkIf config.discord.enable {
    programs.vesktop = {
      enable = true;

      vencord.settings = {
        autoUpdate = true;
        autoUpdateNotification = true;
        notifyAboutUpdates = true;

        plugins = {
          ClearURLs.enabled = true;
          FixYoutubeEmbeds.enabled = true;
        };
      };
    };
  };
}