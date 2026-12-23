{
  description = "Neovim Configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    wrappers.url = "github:nix-community/nix-wrapper-modules";
  };

  outputs = {
    nixpkgs,
    wrappers,
    ...
  }: let
    system = "x86_64-linux";

    pkgs = import nixpkgs {inherit system;};

    # Nur innerhalb von Neovim im PATH
    runtimePkgsDefault = {
      inherit
        (pkgs)
        nixd
        alejandra
        # Suche (plugin/fzf.lua)
        fzf
        ripgrep
        fd
        # Parser bauen (plugin/treesitter.lua)
        tree-sitter
        gcc
        gnutar
        curl
        ;
    };

    mkWrapper = {
      pkgs,
      package,
      runtimePkgs ? {},
      aliases ? [],
    }:
      wrappers.wrappers.neovim.wrap {
        inherit pkgs package;

        settings = {
          inherit aliases;
          config_directory = ./.;
        };

        runtimePkgs = builtins.attrValues (runtimePkgsDefault // runtimePkgs);
      };
  in {
    packages.${system} = {
      default = pkgs.lib.makeOverridable mkWrapper {
        inherit pkgs;
        package = pkgs.neovim-unwrapped;
        aliases = ["vi" "vim"];
      };
    };
  };
}
