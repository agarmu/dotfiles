{
  flake.modules.homeManager.dev =
    { config, ... }:
    {
      programs.nixvim.plugins.treesitter.grammarPackages =
        with config.programs.nixvim.plugins.treesitter.package.builtGrammars; [ rust ];
      programs.nixvim.plugins.lsp.servers.rust_analyzer = {
        enable = true;
        package = null;
        installCargo = false;
        installRustc = false;
      };
    };
}
