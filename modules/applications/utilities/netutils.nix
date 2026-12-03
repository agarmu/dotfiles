{
  flake.modules.homeManager.base =
    { pkgs, ... }:
    let
      net = if pkgs.stdenv.hostPlatform.isLinux then pkgs.iputils else pkgs.inetutils;
    in
    {
      home.packages = with pkgs; [
        aria2 # CLI download utility
        socat # Better netcat
        wget # Web Get (v1)
        wget2 # Web Get (rewritten)
        curl # client for URL
        rsync # fast remote sync
        net
        nmap # Network Discovery tool
        lsof # list open files/ports
        rclone # cloud storage CLI (S3, GDrive, B2, etc.)
        dnsutils # dig, nslookup, etc.
        doggo # pretty dig
        xh # HTTP client
        gping # graphical ping
        whois
        # capture / MITM
        tcpdump # packet capture
        ngrep # grep for network traffic
        mitmproxy # interactive HTTPS proxy
        bandwhich # per-process bandwidth usage
        # recon / scanning
        masscan # fast port scanner
        rustscan # fast port scanner (nmap frontend)
        arp-scan # ARP host discovery
        netcat-gnu # GNU netcat
      ];
      home.shellAliases.ping = "${pkgs.gping}/bin/gping";
    };
  flake.modules.homeManager.linux =
    { pkgs, ... }:
    {
      home.packages = [
        pkgs.nethogs
      ];
    };
  flake.modules.nixos.base = {
    programs.mtr.enable = true;
    services.iperf3 = {
      enable = true;
      openFirewall = true;
    };
  };
}
