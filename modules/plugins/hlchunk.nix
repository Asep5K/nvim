{ pkgs, ... }:
let
  red = "#f38ba8";
  mauve = "#cba6f7";
  pink = "#f5c2e7";
  surface2 = "#585b70";
in
{
  vim.extraPlugins = {
    hlchunk = {
      package = pkgs.vimUtils.buildVimPlugin {
        pname = "hlchunk";
        version = "4ddc056";
        src = pkgs.fetchFromGitHub {
          owner = "shellRaining";
          repo = "hlchunk.nvim";
          rev = "4ddc056e4ca45f1c7dc6aa21935df710b263b1aa";
          hash = "sha256-1ltHngFFCpbsU+k4osyjl4FKXn0AX7bLz+pCG9My+ac=";
        };
      };
      setup = ''
        require("hlchunk").setup({
          chunk = {
            enable = true,
            straight = false,
            delay = 400,
            chars = {
              horizontal_line = "─",
              vertical_line = "│",
              left_top = "╭",
              left_bottom = "╰",
              right_arrow = ">",
            },
            style = {
              { fg = "${mauve}" },
              { fg = "${red}" },
            },
          },
          line_num = {
            enable = true,
            style = "${pink}",
          },
          indent = {
            enable = true,
            style = "${surface2}",
          },
        })
      '';
    };
  };

}
