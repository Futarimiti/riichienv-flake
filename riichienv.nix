{
  lib,
  stdenv,
  python3,
  rustPlatform,
  libiconv,

  src,
}:

python3.pkgs.buildPythonPackage {
  pname = "riichienv";
  version = "0.4.11";
  format = "pyproject";
  inherit src;

  cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };

  buildInputs =
    with python3.pkgs;
    [
      pyyaml
      ipython
      pygments
    ]
    ++ lib.optional stdenv.hostPlatform.isDarwin libiconv;

  nativeBuildInputs = with rustPlatform; [
    cargoSetupHook
    maturinBuildHook
  ];

  pythonImportsCheck = [ "riichienv" ];
}
