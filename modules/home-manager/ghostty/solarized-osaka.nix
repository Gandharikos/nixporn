{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.nixporn;
  inherit (cfg.colorschemes) solarized-osaka;
  inherit (solarized-osaka) slug;
  source = pkgs.nixporn.solarized-osaka;
in
{
  config.nixporn.ghostty.theme = lib.mkIf (cfg.colorscheme == "solarized-osaka") {
    name = slug;
    source = "${source}/extras/ghostty/${slug}";
  };
}
