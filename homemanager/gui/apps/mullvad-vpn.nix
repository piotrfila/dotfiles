{
  config,
  lib,
  pkgs,
  ...
}: let
  util = import ../../../util.nix {inherit config;};
in
  lib.attrsets.recursiveUpdate
  {home.packages = [pkgs.mullvad-vpn];}
  (lib.attrsets.recursiveUpdate
    (util.gui {
      window_rule.mullvad_vpn = {
        match.title = "^(Mullvad VPN)$";
        float = true;
        move = ["monitor_w * 0.117" "monitor_h * 0.237"];
      };
    })
    (util.persist {directories = [".config/Mullvad VPN"];}))
