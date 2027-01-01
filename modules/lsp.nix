{
  vim = {
    lsp = {
      enable = true;
      formatOnSave = true;
      lspconfig.enable = true;
      trouble.enable = true;
      inlayHints.enable = true;

      servers = {
        # c/cpp
        clangd = {
          cmd = [ "clangd" ];
          filetypes = [
            "c"
            "cpp"
            "objc"
            "objcpp"
            "cuda"
            "proto"
          ];

          root_markers = [
            ".clangd"
            ".clang-tidy"
            ".clang-format"
            "compile_commands.json"
            "compile_flags.txt"
            ".git"
          ];
        }; # End of clangd

        # Karat
        rust_analyzer = {
          cmd = [ "rust-analyzer" ];
          filetypes = [ "rust" ];
          root_markers = [
            "Cargo.toml"
            "rust-project.json"
            ".git"
          ];
        }; # End of rust-analyzer

        # Golenk
        gopls = {
          cmd = [ "gopls" ];
          filetypes = [
            "go"
            "gomod"
            "gowork"
            "gotmpl"
          ];
          root_markers = [
            "go.work"
            "go.mod"
            ".git"
          ];
        }; # End of Golenk

        # lua
        lua_ls = {
          cmd = [ "lua-language-server" ];
          filetypes = [ "lua" ];
          root_markers = [
            ".luarc.json"
            ".luarc.jsonc"
            ".git"
          ];
        };
      }; # End of lsp
    };
  };
}
