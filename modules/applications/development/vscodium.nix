{ inputs, ... }:
{
  flake-file.inputs.nix-vscode-extensions = {
    url = "github:nix-community/nix-vscode-extensions";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.modules.nixos.base.nixpkgs.overlays = [ inputs.nix-vscode-extensions.overlays.default ];
  flake.modules.darwin.base.nixpkgs.overlays = [ inputs.nix-vscode-extensions.overlays.default ];

  flake.modules.homeManager.gui =
    { pkgs, ... }:
    {
      programs.vscodium = {
        enable = true;
        package = pkgs.vscodium;
        mutableExtensionsDir = true;
        profiles.default = {
          enableUpdateCheck = false;
          enableExtensionUpdateCheck = false;
          extensions = with pkgs.open-vsx; [
            myriad-dreamin.tinymist
            james-yu.latex-workshop
            redhat.vscode-yaml
            vscodevim.vim
            ms-python.python
            ms-python.debugpy
            detachhead.basedpyright
            charliermarsh.ruff
            dbaeumer.vscode-eslint
            esbenp.prettier-vscode
            ms-azuretools.vscode-docker
            jj-view.jj-view
            rust-lang.rust-analyzer
            ocamllabs.ocaml-platform
            haskell.haskell
            justusadam.language-haskell
            mkhl.direnv
          ];
          userSettings = {
            "editor.fontFamily" = "Nordwand Mono";
            "terminal.integrated.fontFamily" = "Nordwand Mono";
            "editor.fontSize" = 16;
            "terminal.integrated.fontSize" = 16;
            "debug.console.fontSize" = 16;
            "markdown.preview.fontSize" = 16;
            "scm.inputFontSize" = 16;
            "chat.editor.fontSize" = 16;
            "notebook.markup.fontSize" = 16;
            "editor.inlayHints.fontSize" = 16;
            "editor.codeLensFontSize" = 16;
            "python.languageServer" = "None";
            "python.defaultInterpreterPath" = "\${workspaceFolder}/.venv/bin/python";
            "[python]"."editor.defaultFormatter" = "charliermarsh.ruff";
            "[javascript]"."editor.defaultFormatter" = "esbenp.prettier-vscode";
            "[javascriptreact]"."editor.defaultFormatter" = "esbenp.prettier-vscode";
            "[typescript]"."editor.defaultFormatter" = "esbenp.prettier-vscode";
            "[typescriptreact]"."editor.defaultFormatter" = "esbenp.prettier-vscode";
            "[typst]"."editor.defaultFormatter" = "myriad-dreamin.tinymist";
            "ocaml.sandbox".kind = "global";
            "haskell.manageHLS" = "PATH";
            "telemetry.telemetryLevel" = "off";
            "redhat.telemetry.enabled" = false;
            "tinymist.serverPath" = "${pkgs.tinymist}/bin/tinymist";
          };
        };
      };
    };
}
