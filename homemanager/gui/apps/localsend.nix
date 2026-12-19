{
  config,
  lib,
  pkgs,
  ...
}: let
  util = import ../../../util.nix {inherit config;};
in
  lib.attrsets.recursiveUpdate
  {home.packages = [pkgs.localsend];}
  (util.persist {directories = [".local/share/org.localsend.localsend_app"];})
