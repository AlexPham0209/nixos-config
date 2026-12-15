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
      programs.nvf = lib.mkIf cfg.nvf.enable {
        enable = true;

        settings = {
          vim = {
            viAlias = true;
            vimAlias = true;

            # Themes
            theme = {
              enable = true;
              name = "catppuccin";
              style = "mocha";
              transparent = false;
            };

            # Tab and spacing settings
            opts.expandtab = true;
            opts.tabstop = 2;
            opts.shiftwidth = 2;

            # Essentials plugins
            statusline = {
              lualine = {
                enable = true;

                integrations.breadcrumbs = {
                  nvim-navic.enable = true;
                  navbuddy.enable = true;
                  lspsaga.enable = false;
                };
              };
            };

            telescope.enable = true;
            autocomplete.blink-cmp.enable = true;
            snippets.luasnip.enable = true;
            autopairs.nvim-autopairs.enable = true;

            # LSP settings
            lsp = {
              enable = true;
              formatOnSave = true;
              trouble.enable = true;
              otter-nvim.enable = true;
              nvim-docs-view.enable = true;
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

            # Controls visual aspects
            visuals = {
              nvim-scrollbar.enable = true;
              neoscroll-nvim.enable = true;
              twilight-nvim.enable = true;
              satellite-nvim.enable = true;
              nvim-web-devicons.enable = true;
              nvim-cursorline.enable = true;
              cinnamon-nvim.enable = true;
              fidget-nvim.enable = true;

              highlight-undo.enable = true;
              blink-indent.enable = true;
              indent-blankline.enable = true;
            };

            # For specific actions such as <leader> and <C+W> show options and key bindings
            binds = {
              whichKey.enable = true;
              cheatsheet.enable = true;
            };

            # Git options
            git = {
              enable = true;
              gitsigns.enable = true;
              gitsigns.codeActions.enable = false;
            };

            # Setup Treesitter, an efficient parse generator and incremental parsing library; Used for syntax highlighting
            treesitter = {
              indent.enable = true;
              context.enable = true;
            };

            # File system
            # Can move between windows (File tree, editor window, etc) using <C-[hjkl]>
            # To access window options, press <C-W>
            filetree.neo-tree = {
              enable = true;
              setupOpts.enable_cursor_hijack = true;
            };

            # Tab line for selecting files
            tabline = {
              nvimBufferline = {
                enable = true;
              };
            };

            # Notification manager
            notify = {
              nvim-notify.enable = true;
            };

            projects = {
              project-nvim.enable = true;
            };

            minimap = {
              minimap-vim.enable = true;
            };

            dashboard = {
              alpha.enable = true;
            };

            terminal = {
              # Activate terminal by pressing <C-T>
              toggleterm = {
                enable = true;
                lazygit.enable = true;
              };
            };

            utility = {
              smart-paste-nvim.enable = true;
              auto-indent-nvim.enable = true;
              diffview-nvim.enable = true;
              icon-picker.enable = true;
              surround.enable = true;
              leetcode-nvim.enable = true;
              multicursors.enable = true;
              smart-splits.enable = true;
              undotree.enable = true;
              nvim-biscuits.enable = true;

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

            ui = {
              borders.enable = true;
              dropbar-nvim.enable = false;
              noice.enable = true;
              colorizer.enable = true;
              illuminate.enable = true;
              smartcolumn = {
                enable = true;
                setupOpts.custom_colorcolumn = {
                  # this is a freeform module, it's `buftype = int;` for configuring column position
                  nix = "110";
                  ruby = "120";
                  java = "130";
                  go = [
                    "90"
                    "130"
                  ];
                };
              };
              fastaction.enable = true;
            };

            notes = {
              neorg.enable = false;
              orgmode.enable = false;
              todo-comments.enable = true;
            };

            session = {
              nvim-session-manager.enable = false;
            };

            gestures = {
              gesture-nvim.enable = false;
            };

            comments = {
              comment-nvim.enable = true;
            };

            # Custom key maps
            keymaps = [
              # Open file system
              {
                key = "<C-n>";
                mode = "n";
                silent = true;
                action = ":Neotree filesystem reveal left<CR>";
              }
            ];
          };
        };
      };
    });
}
