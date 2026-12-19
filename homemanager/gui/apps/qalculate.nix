{
  config,
  lib,
  pkgs,
  ...
}: let
  util = import ../../../util.nix {inherit config;};
in
  lib.attrsets.recursiveUpdate
  {home.packages = [pkgs.qalculate-qt];}
  (lib.attrsets.recursiveUpdate
    (util.gui {
      window_rule.qualculate = {
        match.class = "(io.github.Qalculate.qalculate-)((qt)|(gtk))$";
        float = true;
        move = ["monitor_w * 0.05" "monitor_h * 0.10"];
        size = ["monitor_w * 0.30" "monitor_h * 0.80"];
      };
    })
    (util.persist {directories = [".config/qalculate"];}))
