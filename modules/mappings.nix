{
  vim.keymaps = [
    {
      mode = "i";
      key = "<C-h>";
      action = "<Left>";
      desc = "move left";
    }
    {
      mode = "i";
      key = "<C-j>";
      action = "<Down>";
      desc = "move down";
    }
    {
      mode = "i";
      key = "<C-k>";
      action = "<Up>";
      desc = "move up";
    }
    {
      mode = "i";
      key = "<C-l>";
      action = "<Right>";
      desc = "move down";
    }
    {
      mode = "i";
      key = "<C-e>";
      action = "<ESC>^i";
      desc = "move beginning of line";
    }
    {
      mode = "i";
      key = "<C-b>";
      action = "<END>";
      desc = "move end of line";
    }
  ];
}
