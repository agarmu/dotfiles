{ inputs, ... }:
{
  flake-file.inputs.roc-overlay = {
    url = "github:roc-lang/roc-overlay";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.modules.homeManager.dev =
    { lib, pkgs, ... }:
    let
      roc = inputs.roc-overlay.packages.${pkgs.stdenv.hostPlatform.system}.nightly;
    in
    {
      home.packages = [ roc ];
      programs.zed-editor.extensions = [ "roc" ];

      programs.nixvim.lsp.servers.roc_ls = {
        enable = true;
        config = {
          cmd = [
            (lib.getExe' roc "roc")
            "experimental-lsp"
          ];
          filetypes = [ "roc" ];
        };
      };
    };
}
