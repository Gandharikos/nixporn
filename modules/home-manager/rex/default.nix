{ config, lib, ... }:
let
  cfg = config.nixporn;
  themeName = "nixporn-${cfg.colorschemes.${cfg.colorscheme}.slug}";
in
{
  config = lib.mkIf (cfg.enable && cfg.rex.enable) {
    xdg.configFile."rex/themes/${themeName}".source = cfg.ghostty.theme.source;
  };
}
