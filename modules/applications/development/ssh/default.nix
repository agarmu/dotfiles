{
  flake.modules.nixos.server = {
    programs.mosh.enable = true;
  };
  flake.modules.nixos.base = {
    programs.ssh.setXAuthLocation = false;
  };
  flake.modules.homeManager.base =
    { pkgs, ... }:
    {
      services.ssh-agent.enable = true;
      home.packages = with pkgs; [ mosh ];
      programs.ssh = {
        enable = true;
        package = pkgs.openssh;
        enableDefaultConfig = false;
        settings."*" = {
          # safety
          forwardAgent = false;
          addKeysToAgent = "no";
          hashKnownHosts = true;
          KexAlgorithms = builtins.concatStringsSep "," [
            "mlkem768x25519-sha256"
            "sntrup761x25519-sha512"
            "sntrup761x25519-sha512@openssh.com"
          ];
          # speed/latency
          compression = true;
          serverAliveInterval = 0;
          serverAliveCountMax = 5;
          # other config
          userKnownHostsFile = "~/.ssh/known_hosts";
          controlMaster = "no";
          controlPath = "~/.ssh/master-%r@%n:%p";
          controlPersist = "no";
        };
      };
    };
}
