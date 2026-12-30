DESCRIPTION = "Plays Blu-ray discs, folders and ISO images"
require conf/license/license-gplv2.inc

DEPENDS = "libbluray libudfread"
RDEPENDS:${PN} = "libbluray libaacs python3-html"

inherit gittag python3-compileall

S = "${UNPACKDIR}/${BP}/src"

SRCREV = "${AUTOREV}"
PV = "git"
PKGV = "V${GITPKGVTAG}"

inherit setuptools3-openplugins

SRC_URI = "git://github.com/oe-alliance-plugins/BlurayPlayer.git;protocol=https;branch=main \
    file://aacs/README.openpli \
"

do_install:append() {
	install -d ${D}${sysconfdir}/xdg/aacs
	install -m 0644 ${UNPACKDIR}/aacs/README.openpli ${D}${sysconfdir}/xdg/aacs/README.openpli
}

FILES:${PN} += "${sysconfdir}/xdg/aacs/README.openpli"
