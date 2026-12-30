{ lib, ... }:
{
  imports = [
    ./alpha.nix
    ./fzf-lua.nix
    ./hlchunk.nix
    ./mywpm.nix
    ./nvimTree.nix
    ./terminal.nix
  ];

  vim = {
    presence.cord-nvim.enable = lib.mkDefault true;
    notes.todo-comments.enable = lib.mkDefault true; # TODO:
    statusline.lualine.enable = lib.mkDefault true;
    binds.whichKey.enable = lib.mkDefault true;
    utility.yazi-nvim.enable = lib.mkDefault true;
    utility.mywpm.enable = lib.mkDefault true;
    git.gitsigns.enable = lib.mkDefault true;
    ui.colorizer.enable = lib.mkDefault true;
    ui.hlchunk.enable = lib.mkDefault true;

    # autocompletions
    autocomplete.blink-cmp = {
      enable = true;
      friendly-snippets.enable = true;
      sourcePlugins = {
        ripgrep.enable = true;
        spell.enable = true;
      };
    };
    # autopairs "" () {} [] `` ''
    autopairs.nvim-autopairs.enable = true;

    comments.comment-nvim = {
      enable = true;
      setupOpts.mappings.basic = true;
    };

    visuals = {
      indent-blankline.enable = true;
      nvim-web-devicons.enable = true;
      highlight-undo.enable = true;
    };

    tabline.nvimBufferline = {
      enable = true;
      mappings = {
        cycleNext = "<tab>";
        cyclePrevious = "<S-tab>";
        closeCurrent = "<leader>bx";
      };
    };
  };
}
