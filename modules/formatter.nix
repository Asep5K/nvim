{
  vim.formatter.conform-nvim = {
    setupOpts.formatters_by_ft = {
      json = [
        "deno"
        "biome"
        "jq"
      ];
      jsonc = [
        "deno"
        "biome"
      ];

      c = [ "clang-format" ];
      cpp = [ "clang-format" ];

      rust = [ "rustfmt" ];

      go = [
        "goimports"
        "gofmt"
      ];

      lua = [
        "stylua"
      ];
    };
  };
}
