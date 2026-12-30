DESCRIPTION = "Search, download and show external subtitles"
require conf/license/license-gplv2.inc

RDEPENDS:${PN} = "python3-asyncio python3-beautifulsoup4 python3-codecs python3-compression python3-difflib python3-rarfile python3-requests python3-xmlrpc unrar"

inherit gittag python3-compileall

S = "${UNPACKDIR}/${BP}/src"

SRCREV = "${AUTOREV}"
PV = "git"
PKGV = "V${GITPKGVTAG}"

inherit setuptools3-openplugins

SRC_URI = "git://github.com/oe-alliance-plugins/SubsSupport.git;protocol=https;branch=main"

FILES:${PN} += "${localstatedir}/lib/subssupport"

do_install:append() {
    install -d ${D}${localstatedir}/lib/subssupport
}
