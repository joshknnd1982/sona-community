# The program's own recipe, with a menu entry, which it doesn't have.
{ src, callPackage, makeDesktopItem }:

let
  entry = makeDesktopItem {
    name = "gypsy-princess-rescue";
    desktopName = "Gypsy Princess Rescue";
    comment = "A story adventure with twenty mini games";
    exec = "gypsy-princess-rescue";
    icon = "applications-games";
    categories = [ "Game" ];
  };
in
(callPackage "${src}/default.nix" { }).overrideAttrs (old: {
  installPhase = old.installPhase + ''
    install -Dm644 -t "$out/share/applications" ${entry}/share/applications/*.desktop
  '';
})
