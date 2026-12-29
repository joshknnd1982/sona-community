# The program's own recipe, with a menu entry, which it doesn't have.
{ src, callPackage, makeDesktopItem }:

let
  entry = makeDesktopItem {
    name = "pink-rainbows-fantasy";
    desktopName = "Pink Rainbows Fantasy";
    comment = "A fantasy story with baking, music and mini games";
    exec = "pink-rainbows-fantasy";
    icon = "pink-rainbows-fantasy";
    categories = [ "Game" ];
  };
in
(callPackage "${src}/default.nix" { }).overrideAttrs (old: {
  installPhase = old.installPhase + ''
    install -Dm644 -t "$out/share/applications" ${entry}/share/applications/*.desktop
  '';
})
