# Neovim Flake

Konfigurasi Neovim berbasis [nvf](https://github.com/NotAShelf/nvf) dan `flake-parts`.
Menyediakan package `default` dan `nvim` untuk `x86_64-linux` dan `aarch64-linux`.

## Screenshot

![Tampilan utama Neovim](assets/main.png)

## Menjalankan

Dari root repo:

```sh
nix run .          # jalankan Neovim
nix run .#nvim     # nama package eksplisit
nix build .        # hasil ada di ./result/bin/nvim
nix fmt            # format dengan nixfmt-tree

# atau langsung dari repo tanpa clone
nix run git+https://codeberg.org/Asep5K/nvim
```

## Pasang di NixOS / Home Manager

Tambahkan repo ini sebagai flake input:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    neovim-flake = {
      url = "git+https://codeberg.org/Asep5K/nvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
}
```

### NixOS

```nix
{
  nixosConfigurations.myhost = nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    specialArgs = { inherit inputs; };
    modules = [
      ({ pkgs, inputs, ... }: {
        environment.systemPackages = [
          inputs.neovim-flake.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];
      })
    ];
  };
}
```

### Home Manager

```nix
{ inputs, pkgs, ... }:
{
  home.packages = [
    inputs.neovim-flake.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
```

## Struktur Repo

```text
flake.nix              # input & output package (nvf + flake-parts)
modules/
  default.nix          # opsi umum, theme, clipboard, treesitter
  formatter.nix        # konfigurasi formatter conform-nvim
  languages.nix        # modul bahasa, treesitter, format
  lsp.nix              # server LSP & fitur LSP
  mappings.nix         # keymap insert mode
  plugins/
    default.nix        # daftar plugin utama
    alpha.nix          # dashboard
    fzf-lua.nix        # fuzzy finder
    hlchunk.nix        # highlight chunk/indent
    mywpm.nix          # WPM tracker (mywpm.nvim)
    nvimTree.nix       # file tree
    terminal.nix       # terminal toggleterm
test/                  # contoh file untuk uji bahasa
assets/main.png        # screenshot README
```

## Konfigurasi Utama

- Theme `catppuccin` (style `mocha`, transparent), syntax highlighting, dan Treesitter aktif.
- Opsi: `tabstop=2`, `shiftwidth=2`, `expandtab=false`, `list`, `cursorline`, `cmdheight=0`.
- Clipboard memakai `wl-copy` (Wayland) dengan register `unnamedplus`.
- `undoFile` aktif; LSP memakai `formatOnSave`, `trouble`, dan `inlayHints`.
- Extra package: `tree-sitter`, `ripgrep`, `fzf`, `bat`, `jq`.

## Plugin Utama

| Kategori | Plugin / Modul |
| --- | --- |
| Dashboard | `alpha-nvim` (theme `theta`) |
| Pencarian | `fzf-lua` |
| File tree | `nvim-tree.lua` |
| Terminal | `toggleterm.nvim` (float) |
| Completion | `blink-cmp`, `friendly-snippets`, source `ripgrep` & `spell` |
| Autopairs | `nvim-autopairs` |
| Komentar | `Comment.nvim` |
| Statusline & tabline | `lualine.nvim`, `nvim-bufferline.lua` |
| Git | `gitsigns.nvim` |
| UI | `which-key.nvim`, `indent-blankline`, `colorizer.nvim`, `highlight-undo`, `hlchunk.nvim`, `nvim-web-devicons` |
| Lainnya | `yazi.nvim`, `cord-nvim`, `todo-comments.nvim`, `trouble.nvim`, `mywpm.nvim` |

## LSP, Formatter, dan Bahasa

| Bahasa / Format | LSP | Formatter |
| --- | --- | --- |
| C / C++ | `clangd` | `clang-format` |
| Go | `gopls` | `goimports`, `gofmt` |
| JSON | — | `deno`, `biome`, `jq` |
| JSONC | — | `deno`, `biome` |
| Lua | `lua-language-server` | `stylua` |
| Rust | `rust-analyzer` | `rustfmt` |
| Nix | `nixd` | `nixfmt` |
| Python | `ty`, `ruff` | `ruff-fix`, `ruff` |
| Bash / Zsh | modul bahasa aktif; `extraDiagnostics` untuk Bash | — |
| YAML | modul bahasa aktif | — |
| Markdown | modul bahasa + `markview-nvim` | — |

`enableTreesitter` dan `enableFormat` aktif secara global. Formatter `conform-nvim`
dikonfigurasi untuk Nix, JSON/JSONC, C/C++, Rust, Go, dan Lua; modul bahasa lain
memakai konfigurasi default dari nvf. Binary LSP/formatter tidak dibundel—pastikan
tersedia di `PATH`.

## Keybindings

`<leader>` di nvf memakai `Space` (spasi). Mapping bawaan plugin lain
dapat dilihat lewat `which-key`.

| Mode | Key | Aksi |
| --- | --- | --- |
| Insert | `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Gerak kiri / bawah / atas / kanan |
| Insert | `<C-e>` | Ke awal baris |
| Insert | `<C-b>` | Ke akhir baris |
| Normal | `<leader>ff` | Cari file (`FzfLua files`) |
| Normal | `<leader>fg` | Grep teks (`FzfLua live_grep`) |
| Normal | `<leader>fb` | Pilih buffer (`FzfLua buffers`) |
| Normal | `<C-n>` | Toggle NvimTree |
| Normal | `<leader>e` | Fokus ke NvimTree |
| Normal | `<C-t>` | Toggle floating terminal (`toggleterm`) |
| Normal | `<Tab>` / `<S-Tab>` | Buffer berikutnya / sebelumnya |
| Normal | `<leader>bx` | Tutup buffer aktif |
| Normal, Visual | `gcc`, `gbc`, `gc`, `gb` | Mapping dasar `Comment.nvim` |
