{
  lib,
  fetchurl,
  stdenvNoCC,
  makeBinaryWrapper,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "rex";
  version = "1.0.0";
  build = "2275";

  src = fetchurl {
    url = "https://dl.superlogical.com/public/rex-app/stable/Rex-${finalAttrs.version}-${finalAttrs.build}.dmg";
    hash = "sha256-bDkZ7sG1zKglqY/LvMSTadlmOuCRzz7IHbShTUCkbb0=";
  };

  nativeBuildInputs = [ makeBinaryWrapper ];

  sourceRoot = ".";

  unpackCmd = ''
    mnt=$(TMPDIR=/tmp mktemp -d -t nix-XXXXXXXXXX)
    function finish {
      /usr/bin/hdiutil detach $mnt -force
      rm -rf $mnt
    }
    trap finish EXIT
    /usr/bin/hdiutil attach -readonly -nobrowse -mountpoint $mnt $curSrc
    cp -a $mnt/Rex.app $PWD/
  '';

  dontBuild = true;
  # already notarized don't screw it up too much
  dontFixup = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/Applications
    cp -a Rex.app $out/Applications/
    makeBinaryWrapper "$out/Applications/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex" $out/bin/rex
    runHook postInstall
  '';

  meta = {
    description = "Rex by Superlogical";
    homepage = "https://superlogical.com";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    license = lib.licenses.unfree;
    platforms = lib.platforms.darwin;
    mainProgram = "rex";
  };
})
