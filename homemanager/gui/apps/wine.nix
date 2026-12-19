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
    home.packages = with pkgs; [
      mono
      winetricks
      wineWow64Packages.stable
    ];
  }
  (lib.attrsets.recursiveUpdate
    (util.gui {env = {WINEPREFIX = "/nix/persist${config.xdg.dataHome}/wine";};})
    (util.persist {directories = [".local/share/wine"];}))
