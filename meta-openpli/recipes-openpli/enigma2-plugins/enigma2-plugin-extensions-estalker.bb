SUMMARY = "IPTV Ministra stalker player by KiddaC"
HOMEPAGE = "https://www.linuxsat-support.com"
MAINTAINER = "kiddac"
PRIORITY = "optional"
require conf/license/license-gplv2.inc

RDEPENDS:${PN} = "gstplayer gstplayer2 enigma2-plugin-systemplugins-serviceapp python3-pillow python3-multiprocessing python3-requests"

inherit gittag allarch python3-compileall

SRCREV = "${AUTOREV}"
PV = "git"
PKGV = "${GITPKGVTAG}"
PR = "r0"

SRC_URI = "git://github.com/kiddac/EStalker.git;branch=master;protocol=https"

FILES:${PN} = " ${libdir}/enigma2/python/Components/Converter/* \
                ${libdir}/enigma2/python/Components/Renderer/* \
                ${libdir}/enigma2/python/Plugins/Extensions/EStalker/*"

do_patch[noexec] = True

do_configure[noexec] = True

do_compile[noexec] = True

do_install() {
	install -d ${D}${libdir}/enigma2/python/Components/Converter
	install -d ${D}${libdir}/enigma2/python/Components/Renderer
	install -d ${D}${libdir}/enigma2/python/Plugins/Extensions/EStalker
	cp -rf ${S}/EStalker/usr/lib/enigma2/python/Components/Converter/*.py ${D}${libdir}/enigma2/python/Components/Converter/
	cp -rf ${S}/EStalker/usr/lib/enigma2/python/Components/Renderer/*.py ${D}${libdir}/enigma2/python/Components/Renderer/
	cp -rf ${S}/EStalker/usr/lib/enigma2/python/Plugins/Extensions/EStalker/* ${D}${libdir}/enigma2/python/Plugins/Extensions/EStalker/
}
