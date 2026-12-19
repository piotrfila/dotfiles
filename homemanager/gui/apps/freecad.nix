{
  config,
  lib,
  pkgs,
  ...
}: let
  util = import ../../../util.nix {inherit config;};
  unstable = import <nixos-unstable> {};
  freecad = unstable.freecad;
in
  lib.attrsets.recursiveUpdate
  {
    home.packages = [
      # workaround for fcitx input method crash
      (pkgs.writeShellScriptBin "freecad" ''
        QT_IM_MODULE=wayland ${freecad}/bin/freecad "$@"
      '')
    ];
    xdg.desktopEntries.freecad = {
      name = "FreeCAD";
      exec = "freecad %F";
      icon = "${freecad}/share/icons/hicolor/scalable/apps/org.freecad.FreeCAD.svg";
    };
  }
  (util.persist {
    directories = [
      ".config/FreeCAD"
      ".local/share/FreeCAD"
    ];
  })
