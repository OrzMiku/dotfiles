{
  lib,
  stdenv,
  fetchFromGitHub,
  rustPlatform,
  openssl,
  cmake,
  pkg-config,
  alsa-lib,
  alsa-plugins,
  pipewire,
  makeWrapper,
  symlinkJoin,
  nasm,
  sqlite,
}:
let
  alsaPluginDir = symlinkJoin {
    name = "mineral-alsa-plugins";
    paths = [
      "${pipewire}/lib/alsa-lib"
      "${alsa-plugins}/lib/alsa-lib"
    ];
  };
in
rustPlatform.buildRustPackage (final: {
  pname = "mineral";
  version = "0.6.1";

  src = fetchFromGitHub {
    owner = "10knamesmore";
    repo = "Mineral";
    rev = "v${final.version}";
    hash = "sha256-4LGCNvc127gQbmre8AGVkVCXQ2MxcTfmSnWLDvoKDF4=";
  };

  cargoHash = "sha256-Xfns1BiHzTWDXua47wmAsvbTgWdVDpOq+f+yT0IsZV0=";

  nativeBuildInputs = [
    cmake
    pkg-config
    nasm
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ];

  buildInputs = [
    openssl
    sqlite
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];

  dontUseCmakeConfigure = true;

  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
    wrapProgram $out/bin/mineral \
      --set-default ALSA_PLUGIN_DIR "${alsaPluginDir}"
  '';
})
