SUMMARY = "The icalendar package is a parser/generator of iCalendar files for use with Python."
HOMEPAGE = "http://icalendar.readthedocs.org"
SECTION = "devel/python"
LICENSE = "BSD-3-Clause"
LIC_FILES_CHKSUM = "file://LICENSE.rst;md5=c1811377eb97cf603a2fc49ed1b0d37f"

DEPENDS = "python3-pytz python3-dateutil python3-hatch-vcs-native"
RDEPENDS:${PN} = "python3-pytz python3-dateutil python3-zoneinfo"

SRC_URI[md5sum] = "2c46f11f5a505f4d355a782d88ab801f"
SRC_URI[sha256sum] = "816a74360ad679c93d2c1db00a44d30cef490f4c3d8d62e4d0e40bd5d1cd5082"

inherit pypi python_setuptools_build_meta

include python3-package-split.inc
