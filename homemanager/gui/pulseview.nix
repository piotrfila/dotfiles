{
  config,
  lib,
  pkgs,
  ...
}: let
  util = import ../../util.nix {inherit config;};
in
  lib.attrsets.recursiveUpdate
  {home.packages = [pkgs.pulseview];}
  (util.persist {files = [".config/sigrok/PulseView.conf"];})
