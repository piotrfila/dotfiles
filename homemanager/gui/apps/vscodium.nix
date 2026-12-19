{
  pkgs,
  lib,
  config,
  ...
}: let
  util = import ../../../util.nix {inherit config;};
in
  lib.attrsets.recursiveUpdate
  {
    home.packages = [pkgs.vscodium];
    xdg.mimeApps.defaultApplications = util.fill-with {
      value = ["codium.desktop"];
      keys = [
        "application/ecmascript"
        "application/java"
        "application/javascript"
        "application/java-byte-code"
        "text/css"
        "text/javascript"
        "text/markdown"
        "text/pascal"
        "text/plain"
        "text/tab-separated-values"
        "text/x-asm"
        "text/x-c"
        "text/x-h"
        "text/x-java-source"
      ];
    };
  }
  (util.persist {
    directories = [
      ".config/VSCodium"
      ".vscode-oss"
    ];
  })
