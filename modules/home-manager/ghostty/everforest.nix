{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.nixporn;
  inherit (cfg.colorschemes.everforest) slug;
  source = pkgs.nixporn.everforest.ghostty;
in
{
  config.nixporn.ghostty.theme = lib.mkIf (cfg.colorscheme == "everforest") {
    name = slug;
    source = "${source}/${slug}.ghostty";
  };
}
