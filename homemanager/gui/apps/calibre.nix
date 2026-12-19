{
  config,
  lib,
  pkgs,
  ...
}: let
  util = import ../../../util.nix {inherit config;};
in
  lib.attrsets.recursiveUpdate
  {
    home.packages = [pkgs.calibre];
    xdg.mimeApps.defaultApplications = util.fill-with {
      value = ["org.xfce.ristretto.desktop"];
      keys = ["application/epub+zip"];
    };
  }
  (util.persist {directories = [".config/calibre"];})
