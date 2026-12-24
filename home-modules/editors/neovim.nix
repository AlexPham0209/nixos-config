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
  };

  config = lib.mkIf config.neovim.enable {
    programs.nvf = {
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

          # Tab and spacing settings (Use two spaces)
          opts.tabstop = 2;
          opts.shiftwidth = 2;

          # Plugins for the statusline at the bottom of the screen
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

          # Additional plugins
          telescope.enable = true;
          autocomplete.blink-cmp.enable = true;
          snippets.luasnip.enable = true;
          autopairs.nvim-autopairs.enable = true;

          # Copy and paste into clipboard
          clipboard = {
            enable = true;
            providers.wl-copy.enable = true;
          };

          # LSP and language settings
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

            # Web development settings
            html.enable = true;
            css.enable = true;
            typescript.enable = true;

            # C/C++ settings
            cmake.enable = true;
            clang.enable = true;

            lua.enable = true;
            typst.enable = true;
          };

          # Controls visual aspects
          visuals = {
            nvim-scrollbar.enable = false;
            satellite-nvim.enable = true;
            nvim-web-devicons.enable = true;
            nvim-cursorline.enable = true;
            cinnamon-nvim.enable = true;
            fidget-nvim.enable = true;
            highlight-undo.enable = true;
            blink-indent.enable = true;
          };

          # For specific actions such as <leader> and <C+W> show options and key bindings
          binds = {
            whichKey = {
              enable = true;
              setupOpts = {
                spec = [
                  (lib.generators.mkLuaInline ''{ "<leader><leader>", group = "Smart-Splits" }'')
                  (lib.generators.mkLuaInline ''{ "<leader>l", group = "LSP" }'')
                  (lib.generators.mkLuaInline ''{ "<leader>g", group = "Lazygit" }'')
                  (lib.generators.mkLuaInline ''{ "<leader>c", group = "Git-Conflict" }'')
                  (lib.generators.mkLuaInline ''{ "<leader>t", group = "Gitsigns Blame" }'')
                  (lib.generators.mkLuaInline ''{ "<leader>t", group = "Yazi" }'')
                ];
              };
            };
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
            autotagHtml = true;
          };

          # File system
          # Can move between windows (File tree, editor window, etc) using <C-[hjkl]>
          # Can resize windows using <M-[hjkl]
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

          # Easy way of deleting buffers while preserving window layout
          mini.bufremove.enable = true;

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
            auto-indent-nvim.enable = false;
            diffview-nvim.enable = true;
            surround.enable = true;
            leetcode-nvim.enable = true;
            multicursors.enable = true;
            smart-splits.enable = true;
            undotree.enable = true;
            nvim-biscuits.enable = true;
            yazi-nvim = {
              enable = true;
              mappings = {
                openYazi = "<leader>yf";
                openYaziDir = "<leader>yd";
                yaziToggle = "<C-Y>";
              };
            };

            motion = {
              hop.enable = false;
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

          keymaps = [
            # Open file system
            {
              key = "<C-n>";
              mode = "n";
              silent = true;
              action = ":Neotree filesystem toggle reveal left<CR>";
              desc = "Toggle Neotree filesystem";
            }
            {
              key = "<leader>bd";
              mode = "n";
              silent = true;
              lua = true;
              action = "function() require('mini.bufremove').delete(0, false) end";
              desc = "Delete Buffer";
            }
            {
              key = "<leader>bo";
              mode = "n";
              silent = true;
              lua = true;
              action = ''
                function()
                  local current = vim.api.nvim_get_current_buf()
                  local bufremove = require('mini.bufremove')
                  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
                    if buf ~= current and vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].buflisted then
                      bufremove.delete(buf, false)
                    end
                  end
                end
              '';
              desc = "Delete Other Buffers";
            }
            {
              key = "<leader>ba";
              mode = "n";
              silent = true;
              lua = true;
              action = ''
                function()
                  local bufremove = require('mini.bufremove')
                  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
                    if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].buflisted then
                      bufremove.delete(buf, false)
                    end
                  end
                end
              '';
              desc = "Delete All Buffers";
            }
            {
              key = "<C-W><C-V>";
              mode = "n";
              silent = true;
              action = ":vnew<CR>";
              desc = "Create New Vertical Window";
            }
            {
              key = "<C-W>n";
              mode = "n";
              silent = true;
              action = ":new<CR>";
              desc = "Create New Horizontal Window";
            }
            {
              key = "<Esc>";
              mode = "t";
              silent = true;
              action = ":<C-\\><C-N>";
              desc = "Exit Terminal Mode";
            }
          ];
        };
      };
    };
  };
}
