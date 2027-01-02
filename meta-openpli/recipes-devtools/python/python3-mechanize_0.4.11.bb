SUMMARY = "Stateful programmatic web browsing, after Andy Lester's Perl module WWW::Mechanize."
HOMEPAGE = "https://github.com/python-mechanize/mechanize"
SECTION = "devel/python"
LICENSE = "BSD-3-Clause"
LIC_FILES_CHKSUM = "file://LICENSE;md5=621053d4e9daec9454e15e60fe40214f"

RDEPENDS:${PN} = "python3-core"

SRC_URI[md5sum] = "3a947277088c3b50c4969a8e8fb31ce4"
SRC_URI[sha256sum] = "544d1e5c97a03f20e726551fea80b5fe46db720491746923e89c9c6960c4b7e8"

inherit pypi setuptools3

include python3-package-split.inc
