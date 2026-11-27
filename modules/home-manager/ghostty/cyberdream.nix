{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.nixporn;
  inherit (cfg.colorschemes) cyberdream;
  inherit (cyberdream) slug;
  source = pkgs.nixporn.cyberdream;
in
{
  config.nixporn.ghostty.theme = lib.mkIf (cfg.colorscheme == "cyberdream") {
    name = slug;
    source = "${source}/extras/ghostty/${slug}";
  };
}
