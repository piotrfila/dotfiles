{
  config,
  lib,
  pkgs,
  ...
}: let
  util = import ../../../util.nix {inherit config;};
in
  lib.attrsets.recursiveUpdate
  {home.packages = [pkgs.gimp3];}
  (util.persist {
    directories = [
      ".config/GIMP"
      ".local/share/gegl-0.4"
    ];
  })
