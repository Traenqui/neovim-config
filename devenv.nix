{pkgs, ...}: {
  # Werkzeuge für die Arbeit an dieser Config. nixd bringt Neovim selbst mit (flake.nix).
  packages = [
    pkgs.alejandra
    pkgs.lua-language-server
    pkgs.stylua
  ];

  # `devenv test`: alles formatiert, Config startet ohne Fehler
  enterTest = ''
    alejandra --check flake.nix devenv.nix
    stylua --check .nvim.lua init.lua after lsp lua plugin
    out=$(nix run "path:$DEVENV_ROOT" -- --headless +qa 2>&1 >/dev/null | grep -E '^(Error|E[0-9]+:)' || true)
    [ -z "$out" ] || { echo "$out"; exit 1; }
  '';
}
