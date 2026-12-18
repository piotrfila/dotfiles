{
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
  impermanence = builtins.fetchTarball "https://github.com/nix-community/impermanence/archive/fa627f4c8b8e92f58f58a73d99ee4e1304e64eb2.tar.gz";
  persist = {
    config,
    files ? [],
    directories ? [],
  }: {
    "/nix/persist" = {
      directories = directories;
      files = files;
    };
  };
}
