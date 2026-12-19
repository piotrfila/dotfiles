{
  config,
  lib,
  pkgs,
  ...
}: let
  unstable = import <nixos-unstable> {};
  util = import ../../../util.nix {inherit config;};
in
  lib.attrsets.recursiveUpdate
  {home.packages = [unstable.mindustry-wayland];}
  (util.persist {directories = [".local/share/Mindustry"];})
