{
  lib
, stdenv
, fetchFromGitHub
, python3              # <-- ADD THIS
}:

stdenv.mkDerivation rec {
  pname = "garamond-mono";
  version = "1.020"; 

  src = fetchFromGitHub {
    owner = "MihailJP";
    repo = "garamond-mono";
    rev = "v${version}";
     hash = "sha256-S191XfQcL8odyQ5EJ1KupB1vuvsyu8P3Pz9+URxcCJU=";  # FIXED: no string interpolation needed
  };

  nativeBuildInputs = [    # <-- ADD THIS BLOCK
    (python3.withPackages (ps: [ ps.fontforge ]))
  ];

  preBuild = ''           # <-- ADD THIS BLOCK
    patchShebangs makefont.py
  '';

  installPhase = ''
    runHook preInstall

    # This will find the .ttf files created by the Makefile
    find . -name "*.ttf" -exec install -Dm644 {} ''$out/share/fonts/truetype/{} \;

    runHook postInstall
  '';

  meta = {
    description = "A monospaced font based on Garamond";
    homepage = "https://github.com/MihailJP/garamond-mono";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
    maintainers = [ ];
  };
}
