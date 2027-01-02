UMMARY = "Python Levenshtein"
HOMEPAGE = "http://github.com/joncasdam/python-Levenshtein"
SECTION = "devel/python"
DEPENDS = "python3"
LICENSE = "LGPL-2.0-or-later"
LIC_FILES_CHKSUM = " file://LICENSE;md5=37addc8bb77be42f2f0a1a68b235556f"

DEPENDS = "ninja-native cmake-native python3-scikit-build-core-native"

PYPI_PACKAGE = "levenshtein"

SRC_URI[md5sum] = "2707418ffa183af63555876eea93a0a1"
SRC_URI[sha256sum] = "3a465bccb3baf0de3d12a06ea260c0eac7d806170106db58d42489757f4d0c0c"

inherit pypi python_setuptools_build_meta

include python3-package-split.inc

INSANE_SKIP:${PN} += "already-stripped"
