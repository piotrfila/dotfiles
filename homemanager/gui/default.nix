{
  config,
  lib,
  osConfig,
  ...
}: let
  util = import ../../util.nix {inherit config lib;};
in
  lib.attrsets.recursiveUpdate
  {
    imports =
      [
        ./dunst.nix
        ./fcitx.nix
        ./hyprland.nix
        ./hyprpaper.nix
        ./pulseview.nix
        ./themes.nix
        ./waybar.nix
        ./wofi.nix
      ]
      ++ (
        if osConfig.hardware.rtl-sdr.enable
        then [./apps/rtl-sdr.nix]
        else []
      )
      ++ (
        if osConfig.programs.obs-studio.enableVirtualCamera
        then [./apps/obs-studio.nix]
        else []
      )
      ++ (
        if osConfig.services.mullvad-vpn.enable
        then [./apps/mullvad-vpn.nix]
        else []
      )
      ++ (
        if osConfig.programs.steam.enable
        then [./apps/steam.nix]
        else []
      )
      ++ (
        if osConfig.programs.thunar.enable
        then [./apps/thunar.nix]
        else []
      );
    xdg = {
      autostart.enable = true;
      mimeApps.enable = true;
    };
  }
  (lib.attrsets.recursiveUpdate
    (util.persist {
      directories = [
        ".config/xfce4/xfconf/xfce-perchannel-xml"
        ".local/state/wireplumber"
        ".pki"
        "Documents"
        "Downloads"
        "Pictures"
      ];
      files = [".local/share/recently-used.xbel"];
    })
    (util.gui {
      env = {
        XCURSOR_SIZE = 24;
        ELECTRON_OZONE_PLATFORM_HINT = "wayland";
        SDL_VIDEODRIVER = "wayland";
        QT_QPA_PLATFORM = "wayland";
        QT_QPA_PLATFORMTHEME = "qt5ct";
        QT_WAYLAND_DISABLE_WINDOWDECORATION = 1;
        QT_AUTO_SCREEN_SCALE_FACTOR = 1;
      };
    }))
