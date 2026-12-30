{ lib, pkgs, ... }:
{
  imports = [
    ./formatter.nix
    ./languages.nix
    ./lsp.nix
    ./mappings.nix
    ./plugins
  ];
  vim = {
    syntaxHighlighting = true;
    treesitter.enable = true;
    extraPackages = with pkgs; [
      tree-sitter
      ripgrep
      fzf
      bat
      jq
    ];
    luaConfigPost = ''
      vim.api.nvim_set_hl(0, "LineNr", { fg = "#cdd6f4" })
    '';
    undoFile.enable = true;
    clipboard = {
      enable = true;
      providers = {
        wl-copy.enable = lib.mkDefault true;
        xclip.enable = lib.mkDefault false;
      };
      registers = "unnamedplus";
    };
    # theme
    theme = {
      enable = true;
      default = "catppuccin";
      themes.catppuccin = {
        enable = true;
        setupOpts = {
          style = "mocha";
          transparent = true;
        };
      };
    };
    opts = {
      cmdheight = 0;
      tabstop = 2;
      shiftwidth = 2;
      expandtab = false;
      list = true;
      cursorline = true;
      cursorlineopt = "screenline";
      listchars = {
        tab = "»─";
        trail = "·";
        lead = "·";
        nbsp = "␣";
      };
    };
  };
}
