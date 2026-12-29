# The program's own recipe, with its modules in a folder of its own
# (shared/apart.nix says why). Story Shelf looks for the Spell Buddy it
# brings next to itself. So both go to libexec/storyshelf, and only Story
# Shelf is in bin: there its spell-buddy would clash with the program Spell
# Buddy.
{ src, callPackage }:

(callPackage ./shared/apart.nix { } "storyshelf" (callPackage "${src}/default.nix" { })).overrideAttrs (old: {
  installPhase = old.installPhase + ''
    mkdir -p "$out/libexec"
    mv "$out/bin" "$out/libexec/storyshelf"
    mkdir "$out/bin"
  '';
  postFixup = (old.postFixup or "") + ''
    wrapPythonProgramsIn "$out/libexec/storyshelf" "$out $pythonPath"
    ln -s ../libexec/storyshelf/storyshelf "$out/bin/storyshelf"
  '';
})
