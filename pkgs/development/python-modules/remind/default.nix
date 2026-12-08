{
  buildPythonPackage,
  fetchFromGitHub,
  coverage,
  pytz,
  tzlocal,
  python-dateutil,
  vobject,
  setuptools,
}:
buildPythonPackage {
  pname = "remind";
  version = "0.19.2-unstable-2026-04-15";

  src = fetchFromGitHub {
    owner = "jspricke";
    repo = "python-remind";
    rev = "ed7784f429af6e839e88c64a4fcc10ef5bf17acf";
    hash = "sha256-H2lGpQNgi/L9oadjOWjMnsxckT2Fcc4iSOCf9zylVd4=";
  };

  pyproject = true;
  build-system = [setuptools];

  buildInputs = [coverage];
  propagatedBuildInputs = [pytz tzlocal python-dateutil vobject];
}
