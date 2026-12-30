{
  lib,
  config,
  pkgs,
  ...
}:
let
  cfg = config.vim.ui.hlchunk;
  red = "#f38ba8";
  mauve = "#cba6f7";
  pink = "#f5c2e7";
  surface2 = "#585b70";

  hlchunkPkg = pkgs.vimUtils.buildVimPlugin {
    pname = "hlchunk";
    version = "4ddc056";
    src = pkgs.fetchFromGitHub {
      owner = "shellRaining";
      repo = "hlchunk.nvim";
      rev = "4ddc056e4ca45f1c7dc6aa21935df710b263b1aa";
      hash = "sha256-1ltHngFFCpbsU+k4osyjl4FKXn0AX7bLz+pCG9My+ac=";
    };
  };
in
{
  options.vim.ui.hlchunk = {
    enable = lib.mkEnableOption "hlchunk.nvim";

    package = lib.mkOption {
      type = lib.types.package;
      default = hlchunkPkg;
      description = "Package hlchunk.nvim yang dipakai.";
    };

    setupOpts = lib.mkOption {
      description = "Opsi yang dikirim ke require('hlchunk').setup(...)";
      default = { };
      type = lib.types.submodule {
        freeformType = lib.types.attrsOf lib.types.anything;

        options = {
          chunk = lib.mkOption {
            default = { };
            type = lib.types.submodule {
              freeformType = lib.types.attrsOf lib.types.anything;
              options = {
                enable = lib.mkOption {
                  type = lib.types.bool;
                  default = true;
                };
                straight = lib.mkOption {
                  type = lib.types.bool;
                  default = false;
                };
                delay = lib.mkOption {
                  type = lib.types.int;
                  default = 400;
                };
                chars = lib.mkOption {
                  default = { };
                  type = lib.types.submodule {
                    freeformType = lib.types.attrsOf lib.types.str;
                    options = {
                      horizontal_line = lib.mkOption {
                        type = lib.types.str;
                        default = "─";
                      };
                      vertical_line = lib.mkOption {
                        type = lib.types.str;
                        default = "│";
                      };
                      left_top = lib.mkOption {
                        type = lib.types.str;
                        default = "╭";
                      };
                      left_bottom = lib.mkOption {
                        type = lib.types.str;
                        default = "╰";
                      };
                      right_arrow = lib.mkOption {
                        type = lib.types.str;
                        default = ">";
                      };
                    };
                  };
                };
                style = lib.mkOption {
                  type = lib.types.listOf lib.types.anything;
                  default = [
                    { fg = mauve; }
                    { fg = red; }
                  ];
                };
              };
            };
          };

          line_num = lib.mkOption {
            default = { };
            type = lib.types.submodule {
              freeformType = lib.types.attrsOf lib.types.anything;
              options = {
                enable = lib.mkOption {
                  type = lib.types.bool;
                  default = true;
                };
                style = lib.mkOption {
                  type = lib.types.str;
                  default = pink;
                };
              };
            };
          };

          indent = lib.mkOption {
            default = { };
            type = lib.types.submodule {
              freeformType = lib.types.attrsOf lib.types.anything;
              options = {
                enable = lib.mkOption {
                  type = lib.types.bool;
                  default = true;
                };
                style = lib.mkOption {
                  type = lib.types.str;
                  default = surface2;
                };
              };
            };
          };
        };
      };
    };
  };

  config = lib.mkIf cfg.enable {
    vim.extraPlugins.hlchunk = {
      package = cfg.package;
      setup = ''
        require("hlchunk").setup(${lib.generators.toLua { } cfg.setupOpts})
      '';
    };
  };
}
