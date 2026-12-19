{
  config,
  lib,
  pkgs,
  ...
}: let
  util = import ../../util.nix {inherit config;};
in
  lib.attrsets.recursiveUpdate
  {
    home.packages = with pkgs; [
      anyzig
      anyzls
    ];
  }
  (util.persist {directories = [".local/share/anyzig"];})
