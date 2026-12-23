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

    # Deutsches Wörterbuch für die Rechtschreibprüfung (after/ftplugin/), Englisch bringt Neovim mit
    spellFile = name: hash: {
      name = "spell/${name}";
      path = pkgs.fetchurl {
        url = "https://ftp.nluug.nl/pub/vim/runtime/spell/${name}";
        sha256 = hash;
      };
    };
    spellDe = pkgs.linkFarm "nvim-spell-de" [
      (spellFile "de.utf-8.spl" "73c7107ea339856cdbe921deb92a45939c4de6eb9c07261da1b9dd19f683a3d1")
      (spellFile "de.utf-8.sug" "13d0ecf92863d89ef60cd4a8a5eb2a5a13a0e8f9ba8d1c6abe47aba85714a948")
    ];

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

        specs.spell-de = spellDe;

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
