{
        config,
        lib,
        inputs,
        pkgs,
        ...
}:
{
        options = {
                audio.enable = lib.mkEnableOption "Use Pipewire Audio Configuration";
        };

        # Enable sound with pipewire.
        config = lib.mkIf config.audio.enable {
                services.pulseaudio.enable = false;
                services.pipewire = {
                        enable = true;
                        pulse.enable = true;
                        alsa = {
                                enable = true;
                                support32Bit = true;
                        };
                };
        };
}
