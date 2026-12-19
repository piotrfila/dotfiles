{
  config,
  lib,
  pkgs,
  ...
}: let
  histfile_path = ".local/state/pythonhst";
  util = import ../../util.nix {inherit config;};
in
  lib.attrsets.recursiveUpdate
  {
    home = {
      packages = [
        (pkgs.python3.withPackages (ps: [
          ps.pyserial
          ps.tkinter
        ]))
      ];
      sessionVariables.PYTHON_HISTORY = histfile_path;
    };
  }
  (util.persist {files = [histfile_path];})
