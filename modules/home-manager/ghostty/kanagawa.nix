{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.nixporn;
  inherit (cfg.colorschemes) kanagawa;
  inherit (kanagawa) slug;
  source = pkgs.nixporn.kanagawa;
in
{
  config.nixporn.ghostty.theme = lib.mkIf (cfg.colorscheme == "kanagawa") {
    name = slug;
    source = "${source}/extras/ghostty/${slug}";
  };
}
