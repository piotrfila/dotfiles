{
  config,
  pkgs,
  ...
}: let
  util = import ../../util.nix;
  unstable = import <nixos-unstable> {};
in {
  home = {
    packages = with pkgs; [
      unstable.anyzig
      unstable.anyzls
    ];
    persistence = util.persist {
      inherit config;
      directories = [".local/share/anyzig"];
    };
  };
}
