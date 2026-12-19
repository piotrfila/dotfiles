{
  config,
  lib,
  pkgs,
  ...
}: let
  util = import ../../../util.nix {inherit config;};
in
  lib.attrsets.recursiveUpdate
  {home.packages = [pkgs.kicad-small];}
  (util.persist {
    directories = [
      ".config/kicad"
      ".local/share/kicad"
    ];
  })
