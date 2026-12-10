{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    neovim.enable = lib.mkEnableOption "Enable NeoVim";
    neovim.nvf.enable = lib.mkEnableOption "Enable NVF";
  };

  config =
    let
      cfg = config.neovim;
    in
    (lib.mkIf cfg.enable {
      # programs.neovim = lib.mkIf (cfg.nvf.enable == false) {
      #   enable = true;
      #   viAlias = true;
      #   vimAlias = true;
      #   configure = {

      #   };
      # };
      programs.nvf = lib.mkIf cfg.nvf.enable {
        enable = true;

        settings = {
          vim = {
            viAlias = true;
            vimAlias = true;

            opts.expandtab = true;
            opts.tabstop = 2;
            opts.shiftwidth = 2;

            statusline.lualine.enable = true;
            telescope.enable = true;
            autocomplete.blink-cmp.enable = true;
            spellcheck.enable = true;

            theme = {
              enable = true;
              name = "catppuccin";
              style = "mocha";
              transparent = false;
            };

            lsp = {
              enable = true;
              formatOnSave = true;
              trouble.enable = true;
              otter-nvim.enable = true;
              nvim-docs-view.enable = true;
            };

            debugger = {
              nvim-dap = {
                enable = true;
                ui.enable = true;
              };
            };

            languages = {
              enableFormat = true;
              enableTreesitter = true;
              enableExtraDiagnostics = true;

              bash.enable = true;
              just.enable = true;
              nu.enable = true;

              nix = {
                enable = config.nix.enable;
                lsp.servers = [ "nixd" ];
                format.type = [ "nixfmt" ];
              };

              python = {
                enable = config.python.enable;
                format.type = [ "ruff" ];
                lsp.servers = [ "ty" ];
              };

              rust = {
                enable = config.rust.enable;
                lsp.servers = [ "rust-analyzer" ];
                format.type = [ "rustfmt" ];
              };

              java = {
                enable = config.java.enable;
              };
            };

            visuals = {
              nvim-scrollbar.enable = true;
              neoscroll-nvim.enable = false;
              twilight-nvim.enable = false;
              satellite-nvim.enable = false;
              nvim-web-devicons.enable = true;
              nvim-cursorline.enable = true;
              cinnamon-nvim.enable = true;
              fidget-nvim.enable = true;

              highlight-undo.enable = true;
              blink-indent.enable = true;
              indent-blankline.enable = true;

              # Fun
              cellular-automaton.enable = false;
            };

            binds = {
              whichKey.enable = true;
              cheatsheet.enable = true;
            };

            git = {
              enable = true;
              gitsigns.enable = true;
              gitsigns.codeActions.enable = false;
            };

            treesitter = {
              indent.enable = true;
              context.enable = true;
            };
            # File system
            filetree.neo-tree = {
              enable = true;
            };

            # Tab line for selecting files
            tabline = {
              nvimBufferline.enable = true;
            };

            # Notification manager
            notify = {
              nvim-notify.enable = true;
            };

            projects = {
              project-nvim.enable = true;
            };

            terminal = {
              toggleterm = {
                enable = true;
                lazygit.enable = true;
              };
            };

            utility = {
              ccc.enable = false;
              smart-paste-nvim.enable = false;
              guess-indent-nvim.enable = false;
              auto-indent-nvim.enable = false;
              vim-wakatime.enable = false;
              diffview-nvim.enable = true;
              yanky-nvim.enable = false;
              qmk-nvim.enable = false; # requires hardware specific options
              icon-picker.enable = true;
              surround.enable = true;
              leetcode-nvim.enable = true;
              multicursors.enable = true;
              smart-splits.enable = true;
              undotree.enable = true;
              nvim-biscuits.enable = true;
              grug-far-nvim.enable = true;

              motion = {
                hop.enable = true;
                leap.enable = true;
                precognition.enable = true;
              };
              images = {
                image-nvim.enable = false;
                img-clip.enable = true;
              };
            };
          };
        };
      };
    });
}
