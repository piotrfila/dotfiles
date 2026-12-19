{
  config,
  lib,
  ...
}: let
  util = import ../../../util.nix {inherit config;};
in
  lib.attrsets.recursiveUpdate
  {
    home.file.".config/Thunar/uca.xml".text = ''
      <actions>
        <action>
          <icon>utilities-terminal</icon>
          <name>Open Terminal Here</name>
          <submenu/>
          <unique-id>1715452666870153-1</unique-id>
          <command>
          kitty %f
          </command>
          <description>Open Terminal Here</description>
          <range/>
          <patterns>*</patterns>
          <startup-notify/>
          <directories/>
        </action>
        <action>
          <icon>utilities-terminal</icon>
          <name>Open VSCodium Here</name>
          <submenu/>
          <unique-id>1715662666870153-1</unique-id>
          <command>
          codium %f
          </command>
          <description>Open VSCodium Here</description>
          <range/>
          <patterns>*</patterns>
          <startup-notify/>
          <directories/>
        </action>
      </actions>
    '';
  }
  (util.gui {
    window_rule = {
      thunar_replace = {
        match.title = "^(Confirm to replace files)$";
        float = true;
      };
      thunar_file_op = {
        match.title = "^(File Operation Progress)$";
        float = true;
      };
    };
  })
