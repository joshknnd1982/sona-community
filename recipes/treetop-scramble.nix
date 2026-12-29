# The program's own recipe, with its modules in a folder of its own
# (shared/apart.nix says why).
{ src, callPackage }:

callPackage ./shared/apart.nix { } "treetop-scramble" (callPackage "${src}/default.nix" { })
