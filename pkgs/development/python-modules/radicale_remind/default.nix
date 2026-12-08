{
  lib,
  fetchFromGitHub,
  buildPythonPackage,
  radicale,
  abook,
  icstask,
  remind,
}:
buildPythonPackage {
  pname = "radicale-remind";
  version = "0.7.1-unstable-2026-10-24";
  format = "setuptools";

  src = fetchFromGitHub {
    owner = "jspricke";
    repo = "radicale-remind";
    rev = "b41281db413766504030cf105666171d923efd75";
    hash = "sha256-rz5rapzbG9J03mvDJhrFDCCs/+sV3Aa/BP9+NFfMreE=";
  };

  nativeBuildInputs = [ radicale ]; # prevent radicale from importing itself
  propagatedBuildInputs = [remind abook icstask];

  pythonImportsCheck = ["radicale"];

  meta = with lib; {
    homepage = "https://github.com/jspricke/radicale-remind";
    description = "Radicale storage backends for Remind and Abook";
    license = with licenses; [
      gpl3
    ];
    maintainers = with maintainers; [jcumming];
  };
}
