{ ... }:
{
  vim.terminal.toggleterm = {
    enable = true;
    setupOpts = {
      direction = "float"; # bisa diganti "horizontal" atau "vertical"
      float_opts = {
        border = "curved"; # pilihan lain: "single", "double", "shadow"
      };
    };
  };
}
