{
  description = "flake buat editor gwejh";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-26.11/nixexprs.tar.zst";
    flake-parts.url = "github:hercules-ci/flake-parts";
    nvf = {
      url = "github:NotAShelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nvf,
      flake-parts,
      ...
    }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];

      perSystem =
        { pkgs, ... }:
        let
          customNeovim = nvf.lib.neovimConfiguration {
            inherit pkgs;
            modules = [ ./modules ];
          };
        in
        {
          packages = {
            default = customNeovim.neovim;
            nvim = customNeovim.neovim;
          };
          formatter = pkgs.nixfmt-tree;
        };
    };
}
