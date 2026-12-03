{
  flake.modules.nixos.base =
    { pkgs, ... }:
    {
      programs.wireshark = {
        enable = true;
        package = pkgs.wireshark;
      };
      users.users.mukul.extraGroups = [ "wireshark" ];
    };
  flake.modules.homeManager.base =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        wireshark-cli # tshark, dumpcap, etc.
        termshark # TUI for tshark
      ];
    };
}
