{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  options = {
    vscode.enable = lib.mkEnableOption "Enable Visual Studio Code";
  };

  config = lib.mkIf config.vscode.enable {
    programs.vscode = {
      enable = true;

      profiles.default = {
        extensions = with pkgs.vscode-extensions; [
          vscodevim.vim
          ms-python.python
          jnoortheen.nix-ide
          ms-vscode.cmake-tools
          ms-azuretools.vscode-docker
          ms-vscode-remote.remote-ssh
          ms-vscode.cpptools
          yzhang.markdown-all-in-one
        ];

        userSettings = {
          # Nix Formatting
          "[nix]" = {
            "editor.tabSize" = 2;
          };

          # Nix LSP support
          "nix.enableLanguageServer" = true;
          "nix.formatterPath" = "nixfmt";
          "nix.serverPath" = "nixd";
          "editor.lineNumbers" = "relative";
          "nix.serverSettings" = {
            "nixd" = {
              "formatting" = {
                "command" = "nixfmt";
              };

              "options" = {
                "nixos" = {
                  "expr" = "(builtins.getFlake \"/absolute/path/to/flake\").nixosConfigurations.<name>.options";
                };
                "home-manager" = {
                  "expr" =
                    "(builtins.getFlake (builtins.toString ./.)).nixosConfigurations.<name>.options.home-manager.users.type.getSubOptions []";
                };

                "nix-darwin" = {
                  "expr" =
                    "(builtins.getFlake \"\${workspaceFolder}/path/to/flake\").darwinConfigurations.<name>.options";
                };
              };
            };
          };
        };

        keybindings = [
          # Go to file
          {
            command = "workbench.action.quickOpen";
            key = "ctrl+shift+n";
          }

          # Go to definition
          {
            command = "editor.action.goToDeclaration";
            key = "ctrl+b";
          }

          # Go to implementation
          {
            command = "editor.action.goToDeclaration";
            key = "ctrl+alt+b";
          }

          # Go to type definition
          {
            command = "editor.action.goToTypeDefinition";
            key = "ctrl+shift+b";
          }

          # Rename
          {
            command = "editor.action.rename";
            key = "shift+f6";
          }

          # Previous tab
          {
            command = "workbench.action.previousEditor";
            key = "alt+left";
          }

          # Next tab
          {
            command = "workbench.action.nextEditor";
            key = "alt+right";
          }

          # Create new terminal
          {
            command = "workbench.action.terminal.new";
            key = "ctrl+shift+t";
          }

          # Open terminal
          {
            command = "workbench.action.terminal.toggleTerminal";
            key = "ctrl+t";
          }
          
          # Go to previous change (editor)
          {
            command = "workbench.action.editor.previousChange";
            key = "ctrl+alt+shift+up";
          }

          # Go to next change (editor) 
          {
            command = "workbench.action.editor.nextChange";
            key = "ctrl+shift+alt+down";
          }

          # # Go to previous change (compare editor)
          # {
          #   command = "workbench.action.compareEditor.previousChange";
          #   key = "ctrl+alt+shift+up";
          # }

          # # Go to next change (compare editor) 
          # {
          #   command = "workbench.action.compareEditor.nextChange";
          #   key = "ctrl+shift+alt+down";
          # }

          # # Go to previous change (multi-diff)
          # {
          #   command = "multiDiffEditor.goToPreviousChange";
          #   key = "ctrl+alt+shift+up";
          # }

          # # Go to next change (multi-diff) 
          # {
          #   command = "multiDiffEditor.goToNextChange";
          #   key = "ctrl+shift+alt+down";
          # }
        ];
      };
    };
  };
}
