-- NixOS-Optionen und Pakete kommen aus der eigenen Flake
local flake = ('(builtins.getFlake "%s")'):format(vim.fn.expand("~/repos/config/nix"))

return {
    cmd = { "nixd" },
    filetypes = { "nix" },
    root_markers = { "flake.nix", ".git" },
    settings = {
        nixd = {
            nixpkgs = { expr = "import " .. flake .. ".inputs.nixpkgs { }" },
            options = {
                nixos = { expr = flake .. ".nixosConfigurations.host.options" },
            },
            formatting = { command = { "alejandra" } },
        },
    },
}
