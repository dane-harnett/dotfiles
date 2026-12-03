{
  config,
  lib,
  ...
}:
let
  cfg = config.karabiner-elements;
in
{
  options = {
    karabiner-elements = {
      enable = lib.mkEnableOption "Enable karabiner-elements";
    };
  };

  config = lib.mkIf cfg.enable {
    homebrew = {
      enable = true;
      casks = [
        "karabiner-elements"
      ];
    };
  };
}
