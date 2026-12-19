{
  config,
  lib,
  pkgs,
  ...
}: let
  util = import ../../util.nix {inherit config;};
  unstable = import <nixos-unstable> {};
in
  lib.attrsets.recursiveUpdate
  {
    home.packages = with pkgs; [
      unstable.anyzig
      unstable.anyzls
    ];
  }
  (util.persist {directories = [".local/share/anyzig"];})
