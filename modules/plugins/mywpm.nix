{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.vim.utility.mywpm;

  volt = pkgs.vimUtils.buildVimPlugin {
    pname = "volt";
    version = "unstable";
    src = pkgs.fetchFromGitHub {
      owner = "nvzone";
      repo = "volt";
      rev = "4351c5c";
      hash = "sha256-WJWI8qwg3HN8QgOUsSyfoJYamf9dF0JvtcZhlA9c7ec=";
    };
  };

  mywpmPkg = pkgs.vimUtils.buildVimPlugin {
    pname = "mywpm";
    version = "unstable-d0e2292";
    src = pkgs.fetchFromGitHub {
      owner = "slowy07";
      repo = "mywpm.nvim";
      rev = "d0e2292e0bf80235db8cf544a260650b49dfeac3";
      hash = "sha256-eqPUUkyGxi6xa2MViL1RcDkzgTlRe/wiKqiFYdRu8I0=";
    };
    dependencies = [ volt ];
  };
in
{
  options.vim.utility.mywpm = {
    enable = lib.mkEnableOption "mywpm.nvim WPM tracker";

    package = lib.mkOption {
      type = lib.types.package;
      default = mywpmPkg;
      description = "Package mywpm.nvim yang dipakai.";
    };

    setupOpts = lib.mkOption {
      description = "Opsi yang dikirim ke require('mywpm').setup(...)";
      default = { };
      type = lib.types.submodule {
        freeformType = lib.types.attrsOf lib.types.anything;

        options = {
          notify_interval = lib.mkOption {
            type = lib.types.int;
            default = 60 * 1000;
            description = "Jeda pengecekan notifikasi dalam milidetik.";
          };
          high = lib.mkOption {
            type = lib.types.int;
            default = 60;
            description = "Batas atas WPM.";
          };
          low = lib.mkOption {
            type = lib.types.int;
            default = 15;
            description = "Batas bawah WPM.";
          };
          high_msg = lib.mkOption {
            type = lib.types.str;
            default = "nice keep it up ⚡";
            description = "Pesan saat WPM >= high.";
          };
          low_msg = lib.mkOption {
            type = lib.types.str;
            default = "hahaha slowhand 🐢";
            description = "Pesan saat WPM <= low.";
          };
          show_virtual_text = lib.mkOption {
            type = lib.types.bool;
            default = true;
            description = "Tampilkan virtual text WPM di editor.";
          };
          notify = lib.mkOption {
            type = lib.types.bool;
            default = true;
            description = "Aktifkan pop-up notifikasi berkala.";
          };
          update_time = lib.mkOption {
            type = lib.types.int;
            default = 300;
            description = "Interval pembaruan WPM (ms).";
          };
          virt_wpm_pos = lib.mkOption {
            type = lib.types.enum [
              "eol"
              "right_align"
              "inline"
            ];
            default = "eol";
            description = "Posisi virtual text WPM.";
          };
          follow_cursor = lib.mkOption {
            type = lib.types.bool;
            default = true;
            description = "Ikuti kursor saat insert mode.";
          };
          virt_wpm = lib.mkOption {
            type = lib.types.anything;
            default = lib.generators.mkLuaInline ''
              function(wpm)
                return ("⌨️ Speed: %.0f WPM"):format(wpm)
              end
            '';
            description = "Fungsi Lua untuk memformat teks virtual WPM.";
          };
        };
      };
    };
  };

  config = lib.mkIf cfg.enable {
    vim.extraPlugins.mywpm = {
      package = cfg.package;
      setup = ''
        require("mywpm").setup(${lib.generators.toLua { } cfg.setupOpts})
      '';
    };
  };
}
