pkgs:
let
  callPackage = pkgs.lib.callPackageWith pkgs;
in
{
  slideconv = callPackage ./slideconv { };
  build-support = callPackage ./build-support { };
  calibre-bin = callPackage ./calibre-bin { };
  catppuccin-terminal = callPackage ./catppuccin-terminal { };
  clipvault = callPackage ./clipvault { };
  firefox-addons = callPackage ./firefox-addons { };
  iosevka-kian = callPackage ./iosevka-kian { };
  iosevka-kian-bin = callPackage ./iosevka-kian-bin { };
  jj-snap = callPackage ./jj-snap { };
  kpfonts = callPackage ./kpfonts { };
  # lazymake = callPackage ./lazymake { };
  nordwand-mono = callPackage ./nordwand-mono { };
  tytanic = callPackage ./tytanic { };
  titillium-web = callPackage ./titillium-web { };
  omry-cli = callPackage ./omry-cli { };
  omry-server = callPackage ./omry-server { };
  open = callPackage ./open { };
  papercut = callPackage ./papercut { };
  prequery = callPackage ./prequery { };
  # qman = callPackage ./qman { };
  rex = callPackage ./rex { };
  why = callPackage ./why { };
  zotero-addons = callPackage ./zotero-addons { };
}
