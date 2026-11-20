{
  lib,
  writers,
  jujutsu,
}:
(writers.writePython3Bin "jj-snap" {
  makeWrapperArgs = [
    "--prefix"
    "PATH"
    ":"
    (lib.makeBinPath [ jujutsu ])
  ];
} (builtins.readFile ./jj_snap.py)).overrideAttrs
  (_: {
    meta = {
      description = "Small tool that automatically performs a snapshot in a jujutsu repo";
      license = lib.licenses.mit;
      platforms = lib.platforms.all;
      mainProgram = "jj-snap";
    };
  })
