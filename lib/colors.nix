{ lib }:
let
  removeHashtag =
    color:
    let
      len = builtins.stringLength color;
      prefix = builtins.substring 0 1 color;
    in
    if prefix == "#" then builtins.substring 1 (len - 1) color else color;

  hexDigits = "0123456789abcdef";

  toHex2 =
    n:
    let
      high = builtins.div n 16;
      low = lib.trivial.mod n 16;
    in
    builtins.substring high 1 hexDigits + builtins.substring low 1 hexDigits;

  rgba =
    hex: alpha:
    let
      h = removeHashtag hex;
      a =
        if lib.isString alpha then
          removeHashtag alpha
        else if lib.isFloat alpha then
          toHex2 (builtins.floor (alpha * 255))
        else
          builtins.toString alpha;
    in
    "rgba(${h}${a})";

  gradient =
    h1: a1: h2: a2: angle:
    lib.strings.concatStringsSep " " [
      (rgba h1 a1)
      (rgba h2 a2)
      "${toString angle}deg"
    ];
  ghosttyTheme = ansi: ''
    background = ${ansi.bg}
    foreground = ${ansi.fg}
    palette = 0=${ansi.black}
    palette = 1=${ansi.red}
    palette = 2=${ansi.green}
    palette = 3=${ansi.yellow}
    palette = 4=${ansi.blue}
    palette = 5=${ansi.magenta}
    palette = 6=${ansi.cyan}
    palette = 7=${ansi.white}
    palette = 8=${ansi.bright_black}
    palette = 9=${ansi.bright_red}
    palette = 10=${ansi.bright_green}
    palette = 11=${ansi.bright_yellow}
    palette = 12=${ansi.bright_blue}
    palette = 13=${ansi.bright_magenta}
    palette = 14=${ansi.bright_cyan}
    palette = 15=${ansi.bright_white}
  '';
in
{
  inherit
    ghosttyTheme
    gradient
    removeHashtag
    rgba
    ;
}
