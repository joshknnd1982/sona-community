# apart.nix: a Python program with its own modules in a folder of its own.
#
# Several programs by Carol and Josh each bring a module called
# app_voices.py, and their own recipes all put it at the same place
# (site-packages). A person's programs share one profile, and Nix refuses
# to install a second program with a file that is there already. So here
# the modules go to lib/NAME, and the program is told to look there.
#
#   apart "dice-dash-party" (callPackage "${src}/default.nix" { })
{ python3 }:

name: program: program.overrideAttrs (old: {
  installPhase = old.installPhase + ''
    mkdir -p "$out/lib/${name}"
    mv "$out/${python3.sitePackages}"/*.py "$out/lib/${name}/"
    rmdir -p --ignore-fail-on-non-empty "$out/${python3.sitePackages}"
  '';
  preFixup = (old.preFixup or "") + ''
    makeWrapperArgs+=(--prefix PYTHONPATH : "$out/lib/${name}")
  '';
})
