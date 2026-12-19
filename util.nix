{
  config ? null,
  lib ? null,
}: {
  desktopEnvironment = "Hyprland";
  fill-with = {
    value,
    keys,
  }: (builtins.listToAttrs (
    builtins.map (x: {
      name = x;
      value = value;
    })
    keys
  ));
  gui = {
    autostart ? [],
    env ? {},
    window_rule ? {},
  }: {
    wayland.windowManager.hyprland.settings = {
      env = builtins.attrValues (
        builtins.mapAttrs (name: value: {_args = [name value];})
        env
      );
      window_rule = builtins.attrValues (
        builtins.mapAttrs (name: value: (value // {name = name;}))
        window_rule
      );
      on =
        if autostart == []
        then []
        else [
          {
            _args = [
              "hyprland.start"
              (lib.generators.mkLuaInline ''
                function()
                  ${builtins.concatStringsSep "\n"
                  (builtins.map (x: "  hl.exec_cmd(\"${x}\")") autostart)}
                end
              '')
            ];
          }
        ];
    };
  };
  impermanence = builtins.fetchTarball "https://github.com/nix-community/impermanence/archive/fa627f4c8b8e92f58f58a73d99ee4e1304e64eb2.tar.gz";
  persist = {
    files ? [],
    directories ? [],
  }: {
    home.persistence."/nix/persist" = {
      directories = directories;
      files = files;
    };
  };
}
