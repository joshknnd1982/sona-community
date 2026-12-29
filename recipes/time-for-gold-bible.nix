# The program's own recipe, with its modules in a folder of its own
# (shared/apart.nix says why). Its menu entry starts the program in its
# author's home folder, which is on no other computer: here it starts this one.
{ src, callPackage }:

(callPackage ./shared/apart.nix { } "time-for-gold-bible" (callPackage "${src}/default.nix" { })).overrideAttrs (old: {
  installPhase = old.installPhase + ''
    sed -i 's|^Exec=.*|Exec=time-for-gold-bible|' "$out/share/applications/time-for-gold-bible.desktop"
  '';
})
