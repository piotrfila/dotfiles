{
  config,
  pkgs,
  ...
}: {
  home = {
    packages = [
      pkgs.gnuradio
      pkgs.gqrx
    ];
    sessionVariables.GRC_PREFS_PATH = "${config.xdg.configHome}/GNU Radio/";
  };
}
