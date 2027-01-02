SUMMARY = "GuessIt - a library for guessing information from video filenames."
HOMEPAGE = "https://doc.guessit.io/"
SECTION = "devel/python"
LICENSE = "LGPL-3.0-only"
LIC_FILES_CHKSUM = "file://LICENSE;md5=bb3ca60759f3202f1ae42e3519cd06bc"

SRC_URI[md5sum] = "eef6b038dcb6fb6a84178601056df499"
SRC_URI[sha256sum] = "d8584e3a612be6bc0cd498f7c3146b07edd464d5e5e0d99fe7283dee90e01828"

inherit pypi python_hatchling

include python3-package-split.inc
