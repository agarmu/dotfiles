{
  flake.modules.homeManager.gui =
    { pkgs, ... }:
    let
      needsShamefulConfig = pkgs.stdenv.hostPlatform.isLinux && pkgs.stdenv.hostPlatform.isAarch64;
    in
    {
      home.packages = [ pkgs.sable ] ++ pkgs.lib.optional (!needsShamefulConfig) pkgs.slack;
      # SHAME ON DISCORD!
      programs.vesktop = {
        enable = needsShamefulConfig;
        settings = {
          minimizeToTray = false;
          hardwareAcceleration = true;
        };
      };
      programs.discord.enable = !needsShamefulConfig;
    };
}
