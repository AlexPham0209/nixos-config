# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
        config,
        pkgs,
        inputs,
        ...
}:
{
        imports = [
                ./hardware-configuration.nix
        ];

        # Nix settings
        nix.settings = {
                substituters = [ "https://cache.nixos-cuda.org" ];
                trusted-public-keys = [
                        "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
                ];
        };

        # Setup experimental packages including Flakes
        nix.settings.experimental-features = [
                "nix-command"
                "flakes"
        ];

        # Allow unfree packages
        nixpkgs.config.allowUnfree = true;

        # Use Grub Bootloader
        grub.enable = true;

        # Set your time zone.
        time.timeZone = "America/New_York";

        # Select internationalisation properties.
        i18n.defaultLocale = "en_US.UTF-8";

        i18n.extraLocaleSettings = {
                LC_ADDRESS = "en_US.UTF-8";
                LC_IDENTIFICATION = "en_US.UTF-8";
                LC_MEASUREMENT = "en_US.UTF-8";
                LC_MONETARY = "en_US.UTF-8";
                LC_NAME = "en_US.UTF-8";
                LC_NUMERIC = "en_US.UTF-8";
                LC_PAPER = "en_US.UTF-8";
                LC_TELEPHONE = "en_US.UTF-8";
                LC_TIME = "en_US.UTF-8";
        };

        # Enable the X11 windowing system.
        # You can disable this if you're only using the Wayland session.
        services.xserver.enable = true;

        # Enable the KDE Plasma Desktop Environment.
        services.displayManager.sddm.enable = true;
        services.desktopManager.plasma6.enable = true;

        # Configure keymap in X11
        services.xserver.xkb = {
                layout = "us";
                variant = "";
        };

        graphics.nvidia.enable = true;
        network.enable = true;
        audio.enable = true;

        # Enable CUPS to print documents.
        services.printing.enable = true;

        # Bluetooth
        hardware.bluetooth.enable = true;

        # Install software across all users
        programs.firefox.enable = true;
        programs.steam.enable = true;
        programs.nix-ld = {
                enable = true;
                libraries = with pkgs; [
                ];
        };

        # List packages installed in system profile.
        # You can use https://search.nixos.org/ to find more packages (and options).
        environment.systemPackages = with pkgs; [
                vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
                wget
                htop
                fastfetch
                lshw
                nixfmt
                nixd
                nixfmt-tree
        ];

        # Some programs need SUID wrappers, can be configured further or are
        # started in user sessions.
        programs.mtr.enable = true;
        programs.gnupg.agent = {
                enable = true;
                enableSSHSupport = true;
        };

        # Enable the OpenSSH daemon.
        services.openssh.enable = true;

        # Clean any configurations older than 30 days
        nix.gc = {
                automatic = true;
                dates = "weekly";
                options = "--delete-older-than 30d";
        };

        system.stateVersion = "26.05"; # Did you read the comment?
}
