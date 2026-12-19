{
  config,
  lib,
  ...
}: let
  util = import ../util.nix {inherit config;};
in
  lib.attrsets.recursiveUpdate
  {
    programs.bash.enable = false;
    programs.fish = {
      enable = true;

      functions = {
        mkcd = "mkdir $argv[1]; cd $argv[1]";
        mkshell = "nix-shell --run fish ~/Source/dotfiles/shells/$argv[1].nix";
        p = "nix-shell -p --run fish $argv";
        fr = "df -h; free -h";
      };

      interactiveShellInit = ''
        set fish_greeting ""
      '';

      loginShellInit = ''
        if test -z $DISPLAY
          and test $(tty) = /dev/tty1
          exec start-hyprland
        end
      '';
    };
  }
  (util.persist {directories = [".local/share/fish"];})
