{ lib, ... }:
{
  vim = {
    lsp = {
      enable = true;
      formatOnSave = true;
      lspconfig.enable = true;
      trouble.enable = true;
      inlayHints.enable = true;
    }; # End of lsp

    languages = {
      enableTreesitter = true;
      enableFormat = true;

      # Markdown
      markdown = {
        enable = true;
        extensions.markview-nvim = {
          enable = true;
          setupOpts.lazy = true;
        };
      }; # End of Markdown

      # nix
      nix = {
        enable = true;
        format.type = [ "nixfmt" ];
        lsp.servers = [ "nixd" ];
      }; # End of nix

      # bash (.sh|.zsh)
      bash = {
        enable = lib.mkDefault true;
        extraDiagnostics.enable = true;
      }; # End of bash

      # zsg (zshell)
      zsh.enable = true;
      rust.enable = true; # hahahahahahahahahah
      yaml.enable = true;

      # python blyat
      python = {
        enable = true;
        lsp.servers = [
          "ty"
          "ruff"
        ];
        format = {
          type = [
            "ruff-fix"
            "ruff"
          ];
        };
      }; # End of python blyat
    }; # End of languages
  };
}
