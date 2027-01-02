DESCRIPTION = "iniparse is a INI parser for Python"
HOMEPAGE = "http://code.google.com/p/iniparse/"
SECTION = "devel/python"
PRIORITY = "optional"

require conf/license/license-gplv2.inc

SRC_URI[md5sum] = "c06438d5c3900d910da312ff8db6ba2b"
SRC_URI[sha256sum] = "9cadfd7dfa551aed58f91f333321753a4d7df6ff765651fda5affefface33fe8"

inherit pypi setuptools3
