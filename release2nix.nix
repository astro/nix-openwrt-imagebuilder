{ lib
, writeShellApplication
, curl
, jq
, nix
, nixfmt
, packages2nix
, jqlibdir
, coreutils
}:

writeShellApplication {
  name = "release2nix";
  runtimeInputs = [
    coreutils
    curl
    jq
    nix
    nixfmt
  ];

  runtimeEnv = {
    JQLIBS = "-L${jqlibdir}";
    PACKAGES2NIX = "${packages2nix}/bin/packages2nix";
  };
  text = lib.readFile ./release2nix.sh;
}
