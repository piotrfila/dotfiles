{
  config,
  lib,
  pkgs,
  ...
}: let
  util = import ../../../util.nix {inherit config;};
in
  lib.attrsets.recursiveUpdate
  {home.packages = [pkgs.spotify];}
  (util.persist {directories = [".config/spotify"];})
