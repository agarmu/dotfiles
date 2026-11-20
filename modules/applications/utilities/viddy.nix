{
  flake.modules.homeManager.base =
    { pkgs, lib, ... }:
    let
      # viddy reads `config.toml` from directories' ProjectDirs("dev", "sachaos", "viddy")
      # config_local_dir: ~/Library/Application Support/dev.sachaos.viddy on darwin,
      # $XDG_CONFIG_HOME/viddy elsewhere.
      configFile = (pkgs.formats.toml { }).generate "viddy-config.toml" {
        # Run watched commands through zsh instead of the default `sh`.
        general.shell = "zsh";
      };
      inherit (pkgs.stdenv.hostPlatform) isDarwin;
    in
    {
      # Modern `watch` replacement (diffs, history, pause, search).
      home.packages = [ pkgs.viddy ];

      home.file."Library/Application Support/dev.sachaos.viddy/config.toml" = lib.mkIf isDarwin {
        source = configFile;
      };
      xdg.configFile."viddy/config.toml" = lib.mkIf (!isDarwin) {
        source = configFile;
      };
    };
}
