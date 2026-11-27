{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.nixporn;
  inherit (cfg.colorschemes) rose-pine;
  inherit (rose-pine) slug;
  sources = pkgs.nixporn.rose-pine;
in
{
  config.nixporn.ghostty.theme = lib.mkIf (cfg.colorscheme == "rose-pine") {
    name = slug;
    source = "${sources.ghostty}/dist/${slug}";
  };
}
