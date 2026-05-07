{
  lixPackageSets,
  fetchFromGitHub,
  lib,
  stdenv,
}:
let
  _ver = "2.96";
  _longVer = "${_ver}.0";
in

lixPackageSets."lix_${lib.replaceString "." "_" _ver}".lix.overrideAttrs {
  pname = "netf-lix";
  version = _longVer;

  src = fetchFromGitHub {
    owner = "feel-co";
    repo = "netflix";
    tag = "${_longVer}-netflix";
    hash = "sha256-89TlUkGr4M1lLnW3RMcXrpQrAE+jFmk16e7hcf+x/+E=";
  };

  doInstallCheck = false;
}
