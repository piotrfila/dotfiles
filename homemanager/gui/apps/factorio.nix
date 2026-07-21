{
  config,
  lib,
  pkgs,
  ...
}: let
  secrets = import ../../../secrets.nix;
  util = import ../../../util.nix;
  unstable = import <nixos-unstable> {};
  factorio-pkg =
    (unstable.factorio-space-age-experimental.override {
      username = secrets.factorio.username;
      token = secrets.factorio.token;
    }).overrideAttrs {
      # Allowing unfree packages does not work for me right now
      meta.license = lib.licenses.mit;
    };
in
  if secrets.factorio != null
  then {
    home = {
      packages = [factorio-pkg];

      persistence = util.persist {
        inherit config;
        directories = [
          ".factorio"
        ];
      };
    };
  }
  else {}
