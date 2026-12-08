{ config, lib, inputs, pkgs, ... }: {
  options = {
    neovim.enable = lib.mkEnableOption "Enable Neovim";
  };

  config = lib.mkIf config.neovim.enable {
    programs.nvf = {
    enable = true;

    settings = {
      vim = {
        viAlias = true;
        vimAlias = true;

        statusline.lualine.enable = true;
        telescope.enable = true;
        autocomplete.nvim-cmp.enable = true;

        spellcheck.enable = true;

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

        git = {
          enable = true;
          gitsigns.enable = true;
          gitsigns.codeActions.enable = false;
        };        

        treesitter.context.enable = true;

        # File system 
        filetree.neo-tree = {
          enable = true;
        };

      };
    };
  };
  };
}