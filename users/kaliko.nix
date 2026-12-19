{
  config,
  pkgs,
  ...
}: let
  util = import ../util.nix {};
in {
  home-manager = {
    useUserPackages = true;
    useGlobalPkgs = true;
    users.kaliko.imports = [
      "${util.impermanence}/home-manager.nix"
      ../homemanager
    ];
  };

  users.users.kaliko = {
    extraGroups = [
      "input"
      "dialout"
      "plugdev"
      "udev"
      "wheel"
    ];
    hashedPasswordFile = "/nix/persist/home/kaliko/passwd";
    isNormalUser = true;
    shell = pkgs.fish;
  };

  # users.extraGroups.docker.members = let
  #   docker = config.virtualisation.docker;
  # in
  #   if (docker.enable || docker.rootless.enable)
  #   then ["kaliko"]
  #   else [];
}
