{
  config,
  lib,
  pkgs,
  ...
}: let
  util = import ../../../util.nix {inherit config;};
in
  lib.attrsets.recursiveUpdate
  {
    programs.keepassxc = {
      enable = true;
      autostart = true;
    };
  }
  (lib.attrsets.recursiveUpdate
    (util.gui {
      window_rule.keepassxc_browser_integration = {
        match.title = "^(KeePassXC - Browser Access Request)$";
        float = true;
        move = ["monitor_w * 0.30" "monitor_h * 0.30"];
        size = ["monitor_w * 0.40" "monitor_h * 0.40"];
      };
    })
    (util.persist {directories = [".config/keepassxc"];}))
