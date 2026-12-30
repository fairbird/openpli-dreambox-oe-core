DESCRIPTION = "Weather forecast of Yahoo for 10 days"
require conf/license/license-gplv2.inc

RDEPENDS:${PN} = "python3-compression python3-html python3-json python3-netclient python3-twisted-core"

inherit gittag python3-compileall

S = "${UNPACKDIR}/${BP}/src"

SRCREV = "${AUTOREV}"
PV = "git"
PKGV = "V${GITPKGVTAG}"

inherit setuptools3-openplugins

SRC_URI = "git://github.com/oe-alliance-plugins/YahooWeather.git;protocol=https;branch=main"
