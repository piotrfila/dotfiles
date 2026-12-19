{
  config,
  lib,
  pkgs,
  ...
}: let
  util = import ../../../util.nix {inherit config;};
in
  lib.attrsets.recursiveUpdate
  {home.packages = [pkgs.starsector];}
  (util.persist {directories = [".local/share/starsector"];})
