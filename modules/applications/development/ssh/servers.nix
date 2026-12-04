{ lib, ... }:
let
  pad = k: s: if (builtins.stringLength s) >= k then s else "0${pad (k - 1) s}";
  padn = k: n: pad k (toString n);
  purdueUsername = "agarw396";
  purdueCSSystem = sn: {
    name = "${sn}";
    value = {
      hostname = "${sn}.cs.purdue.edu";
      user = purdueUsername;
      proxyJump = "data";
    };
  };
  serverrange =
    pfx: lb: ub:
    map (x: "${pfx}${padn 2 x}") (lib.lists.range lb ub);
  serverNames = (serverrange "mc" 18 21) ++ (serverrange "borg" 1 24) ++ (serverrange "xinu" 1 21);
  bad-ssh-no-pq = {
    PubkeyAcceptedAlgorithms = "-ssh-mldsa44-ed25519*";
  };
  servers = builtins.listToAttrs (map purdueCSSystem serverNames) // {
    "vulcan" = {
      hostname = "vulcan.moe";
      user = "mukul";
      port = 4225;
    };
    "vps" = {
      hostname = "vps.mukulagarwal.net";
      user = "mukul";
    };
    "github.com" = bad-ssh-no-pq // {
      user = "git";
    };
    "gh-test" = bad-ssh-no-pq // {
      hostname = "github.com";
      user = "git";
    };
    "scholar" = {
      hostname = "scholar.rcac.purdue.edu";
      user = "agarw396";
      proxyJump = "data";
    };
    "data" = {
      hostname = "data.cs.purdue.edu";
      user = "agarw396";
    };
    "hp-aio" = bad-ssh-no-pq // {
      hostname = "hp-all-in-one.tail7434b.ts.net";
      user = "mukul";
    };
    "phack" = {
      hostname = "phack.sh";
      user = "mukul";
      port = 10022;
    };
  };
in
{
  flake.modules.homeManager.base = {
    programs.ssh.settings = servers;
  };
}
