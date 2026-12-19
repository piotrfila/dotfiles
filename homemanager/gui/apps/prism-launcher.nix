{
  config,
  lib,
  pkgs,
  ...
}: let
  util = import ../../../util.nix {inherit config lib;};
in
  lib.attrsets.recursiveUpdate
  {home.packages = [pkgs.prismlauncher];}
  (lib.attrsets.recursiveUpdate
    (util.gui {
      window_rule = {
        minecraft = {
          match.class = "^(Minecraft)";
          tile = true;
        };
        prismlauncher_wait = {
          match.title = "^(Please wait).*(Prism Launcher)";
          float = true;
        };
      };
    })
    (util.persist {directories = [".local/share/PrismLauncher"];}))
