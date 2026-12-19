{
  lib,
  pkgs,
  ...
}: let
  util = import ../../util.nix {inherit lib;};
in
  lib.attrsets.recursiveUpdate
  {
    i18n.inputMethod = {
      enable = true;
      type = "fcitx5";
      fcitx5 = {
        addons = [
          pkgs.fcitx5-mozc
          pkgs.fcitx5-gtk
        ];
        waylandFrontend = true;
      };
    };
  }
  (lib.attrsets.recursiveUpdate
    (util.gui {
      autostart = ["fcitx5 -d"];
      env = {
        XMODIFIERS = "@im=fcitx";
        XMODIFIER = "@im=fcitx";
        #GTK_IM_MODULE = "fcitx";
        QT_IM_MODULE = "fcitx";
        QT_IM_MODULEs = "wayland;fcitx;ibus";
      };
    })
    (util.persist {directories = [".config/fcitx5"];}))
