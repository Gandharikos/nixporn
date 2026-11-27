{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.nixporn;
  inherit (cfg.colorschemes) tokyonight;
  inherit (tokyonight) slug;
  source = pkgs.nixporn.tokyonight;
in
{
  config.nixporn.ghostty.theme = lib.mkIf (cfg.colorscheme == "tokyonight") {
    name = slug;
    source = "${source}/extras/ghostty/${slug}";
  };
}
