{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.nixporn;
  inherit (cfg.colorschemes) catppuccin;
  inherit (catppuccin) flavor;
  sources = pkgs.nixporn.catppuccin;
  themeName = "catppuccin-${flavor}";
in
{
  config.nixporn.ghostty.theme = lib.mkIf (cfg.colorscheme == "catppuccin") {
    name = themeName;
    source = "${sources.ghostty}/themes/${themeName}.conf";
  };
}
