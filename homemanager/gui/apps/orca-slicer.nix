{
  config,
  lib,
  pkgs,
  ...
}: let
  util = import ../../../util.nix {inherit config;};
in
  lib.attrsets.recursiveUpdate
  {home.packages = [pkgs.orca-slicer];}
  (util.persist {
    directories = [
      ".config/OrcaSlicer"
      ".local/share/orca-slicer"
    ];
  })
