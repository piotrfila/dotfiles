{
  config,
  lib,
  ...
}: let
  util = import ../util.nix {inherit config;};
  unstable = import <nixos-unstable> {};
in
  lib.attrsets.recursiveUpdate
  {home.packages = [unstable.winboat];}
  (util.persist {
    directories = [
      ".config/winboat"
      ".local/share/winboat"
      ".winboat"
    ];
  })
