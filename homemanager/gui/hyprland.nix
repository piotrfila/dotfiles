{
  config,
  lib,
  pkgs,
  ...
}: let
  util = import ../../util.nix {inherit config lib;};
in
  lib.attrsets.recursiveUpdate
  {
    imports = [
      ./scripts/screenshot.nix
      ./scripts/toggle-calc.nix
    ];

    wayland.windowManager.hyprland = let
      mainMod = "SUPER";
    in {
      enable = true;
      configType = "lua";
      package = pkgs.hyprland;
      portalPackage = pkgs.xdg-desktop-portal-hyprland;
      sourceFirst = false;
      xwayland.enable = true;

      extraConfig = ''
        require("extra")

        -- Move/resize windows with mainMod + LMB/RMB and dragging
        hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
        hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

        -- Workspace switch
        for ws = 1, 10 do
          local key = tostring(ws % 10)
          hl.bind("${mainMod} + " .. key, hl.dsp.focus({ workspace = ws }))
          hl.bind("${mainMod} + SHIFT + " .. key, hl.dsp.window.move({ workspace = ws }))
        end

        hl.curve("myBezier", {
          type = "bezier",
          points = { { 0.05, 0.9 }, { 0.1, 1.05 } },
        })

        hl.animation({ leaf = "windows", enabled = true, speed = 7, bezier = "myBezier" })
        hl.animation({ leaf = "windowsOut", enabled = true, speed = 7, bezier = "default", style = "popin 80%" })
        hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
        hl.animation({ leaf = "borderangle", enabled = true, speed = 8, bezier = "default" })
        hl.animation({ leaf = "fade", enabled = true, speed = 7, bezier = "default" })
        hl.animation({ leaf = "workspaces", enabled = true, speed = 6, bezier = "default" })
        hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 3, bezier = "default", style = "slidefadevert 20%" })

        -- Special keybinds
        hl.bind("${mainMod} + C", hl.dsp.window.kill())
        hl.bind("${mainMod} + SHIFT + X", hl.dsp.exit())
        hl.bind("${mainMod} + SHIFT + V", hl.dsp.window.float("toggle"))

        -- Move focus with mainMod + arrow keys
        for _, dir in ipairs({"left", "right", "up", "down"}) do
          hl.bind("${mainMod} + " .. dir, hl.dsp.focus({ direction = dir }))
        end

        -- General
        hl.config({
          animations = {
            enabled = true,
            workspace_wraparound = true,
          },

          dwindle = {
            preserve_split = true,
          },

          ecosystem = {
            enforce_permissions = true,
            no_donation_nag = true,
            no_update_news = true,
          },

          general = {
            border_size = 1,
            extend_border_grab_area = 4,
            gaps_in = 5,
            gaps_out = 10,
            layout = "dwindle",
            resize_on_border = true,

            col = {
              active_border = {
                colors = { 0x33ccffee, 0x00ff99ee },
                angle = 45,
              },
              inactive_border = 0x595959aa,
            },

            snap = {
              enabled = true,
            },
          },

          input = {
            accel_profile = "flat",
            emulate_discrete_scroll = 0,
            follow_mouse = 1,
            focus_on_close = 1,
            kb_layout = "pl",
            numlock_by_default = true,

            touchpad = {
              natural_scroll = true,
              scroll_factor = 0.5,
            },
          },

          misc = {
            disable_autoreload = true,
            disable_hyprland_logo = true,
            disable_splash_rendering = true,
            enable_swallow = true,
            middle_click_paste = false,
            swallow_exception_regex = "^(wev)$",
            swallow_regex = "^(kitty)|(Alacritty)$",
          },

          render = {
            async_commit = true,
          },
        })

        -- Workspace rules
        hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
        hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })
      '';

      settings = {
        bind = builtins.attrValues (
          builtins.mapAttrs (key: program: {
            _args = [
              key
              (lib.generators.mkLuaInline "hl.dsp.exec_cmd(\"${program}\")")
            ];
          })
          {
            # app launchers
            "${mainMod} + D" = "discord";
            "${mainMod} + E" = "thunar";
            "${mainMod} + F" = "librewolf";
            "${mainMod} + SHIFT + F" = "librewolf --private-window";
            "${mainMod} + CTRL + F" = "MOZ_ENABLE_WAYLAND=0 librewolf";
            "${mainMod} + G" = "steam";
            "${mainMod} + I" = "gimp";
            "${mainMod} + K" = "kicad";
            "${mainMod} + M" = "prismlauncher";
            "${mainMod} + N" = "obsidian";
            "${mainMod} + O" = "obs";
            "${mainMod} + Q" = "toggle-calc";
            "${mainMod} + SHIFT + Q" = "qalculate-gtk";
            "${mainMod} + P" = "sh -c \\\"if [ $(pidof waybar) ]; then pkill waybar; else waybar; fi\\\"";
            "${mainMod} + R" = "wofi --show drun --allow-images --allow-markup";
            "${mainMod} + S" = "spotify";
            "${mainMod} + T" = "kitty";
            "${mainMod} + SHIFT + T" = "alacritty";
            "${mainMod} + V" = "mullvad-vpn";
            "${mainMod} + W" = "chromium";
            "${mainMod} + SHIFT + W" = "chromium --incognito";

            "CTRL + ALT + DELETE" = "missioncenter";
            "CTRL + ESCAPE" = "missioncenter";

            "${mainMod} + SHIFT + S" = "screenshot";
            "Print" = "screenshot";

            # Fn keys
            "XF86AudioMute" = "volume mute"; # F1
            "XF86AudioLowerVolume" = "volume down"; # F2
            "XF86AudioRaiseVolume" = "volume up"; # F3
            "XF86MonBrightnessDown" = "brightness down"; # F4
            "XF86MonBrightnessUp" = "brightness up"; # F5
            "XF86Launch1" = "codium ~/Source/dotfiles"; # F12
            "${mainMod} + F12" = "codium ~/Source/dotfiles"; # F12
          }
        );
      };
    };
  }
  (lib.attrsets.recursiveUpdate
    (util.gui {
      window_rule = {
        xwaylandvideobridge = {
          match = {class = "^(xwaylandvideobridge)$";};
          no_anim = true;
          no_focus = true;
          no_initial_focus = true;
          opacity = "0.0 override 0.0 override";
        };
        single_window_no_border_tv1 = {
          match = {workspace = "w[tv1]";};
          border_size = 0;
          rounding = 0;
          tile = true;
        };
        single_window_no_border_f1 = {
          match = {workspace = "f[1]";};
          border_size = 0;
          rounding = 0;
          tile = true;
        };
      };
    })
    (util.persist {
      directories = [".local/share/hyprland"];
      files = [".config/hypr/extra.lua"];
    }))
