{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.antigravity-cli;
in
{
  options = {
    antigravity-cli = {
      enable = lib.mkEnableOption "Enable antigravity-cli";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      pkgs.antigravity-cli
    ];
  };
}
