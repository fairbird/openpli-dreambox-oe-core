MAINTAINER = "oscam"
SUMMARY:${PN} = "OSCam ${PKGV}"
DESCRIPTION:${PN} = "OSCam Open Source Softcam\n \
- latest trunk"

SRC_URI += "gitsm://github.com/oscam-mirror/oscam.git;protocol=https;branch=master \
	file://oscam-stale-ecm-info.patch \
"

CAMNAME ??= "oscam"
OSCAM_CONFDIR = "oscam"

EXTRA_OECMAKE += "\
	-DHAVE_PCSC=0 \
"

require oscam-common.inc

inherit gittag

SRCREV = "${AUTOREV}"

PKGV = "${GITPKGVTAG}"
PR = "r7"
