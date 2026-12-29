# The program's own recipe, with a menu entry, which it doesn't have.
{ src, callPackage, makeDesktopItem }:

let
  entry = makeDesktopItem {
    name = "purple-desserts";
    desktopName = "Purple Desserts";
    genericName = "Games for all ages";
    comment = "Eight games in one window";
    exec = "purple-desserts";
    icon = "applications-games";
    categories = [ "Game" "KidsGame" ];
  };
in
(callPackage "${src}/default.nix" { }).overrideAttrs (old: {
  installPhase = old.installPhase + ''
    install -Dm644 -t "$out/share/applications" ${entry}/share/applications/*.desktop
  '';
})
