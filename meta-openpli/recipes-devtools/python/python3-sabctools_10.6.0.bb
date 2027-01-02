SUMMARY = "C implementations of functions for use within SABnzbd"
SECTION = "devel/python"
LICENSE = "GPL-2.0-only"
LIC_FILES_CHKSUM = "file://LICENSE.md;md5=892f569a555ba9c07a568a7c0c4fa63a"

DEPENDS = "python3-scikit-build-core-native ninja-native"

SRC_URI[md5sum] = "52647cf86e40f005c38f4e9c63bf1d85"
SRC_URI[sha256sum] = "d59805ad262158ce187791a5caaa041987a42d600f93e73db8cbe4154bb7e888"

SRC_URI:append = " file://0001-detect-target-arch-from-compiler.patch"

inherit pypi python_hatchling

include python3-package-split.inc

INSANE_SKIP:${PN} += "already-stripped"
