{ inputs, ... }:
let
  theme = {
    catppuccin = {
      enable = true;
      autoEnable = true;
      flavor = "latte";
      accent = "mauve";
    };
  };
in
{
  flake-file.inputs.catppuccin = {
    url = "github:catppuccin/nix";
    inputs.nixpkgs.follows = "nixpkgs";
  };
  flake.modules.nixos.base.imports = [
    inputs.catppuccin.nixosModules.catppuccin
    theme
  ];
  flake.modules.darwin.base.imports = [
    inputs.catppuccin.darwinModules.catppuccin
    theme
  ];
  # no need to apply theme globally
  flake.modules.darwin.base.catppuccin.fish.enable = false;
  flake.modules.nixos.base.catppuccin.fish.enable = false;
  flake.modules.homeManager.base = {
    imports = [
      inputs.catppuccin.homeModules.catppuccin
      theme
    ];
    # Nixvim configures its own Catppuccin plugin.
    catppuccin.nvim.enable = false;
  };
  flake.modules.homeManager.linuxGui = { config, pkgs, ... }: {
    gtk = {
      enable = true;
      font = {
        name = "Source Sans 3";
        package = pkgs.source-sans;
        size = 12;
      };
      theme = {
        name = "catppuccin-${config.catppuccin.flavor}-${config.catppuccin.accent}-standard+default";
        package = pkgs.catppuccin-gtk.override {
          accents = [ config.catppuccin.accent ];
          variant = config.catppuccin.flavor;
        };
      };
    };
    qt = {
      enable = true;
      platformTheme.name = "kvantum";
      style.name = "kvantum";
    };
    catppuccin.kvantum.enable = true;
  };
}
