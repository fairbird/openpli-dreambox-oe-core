INSANE_SKIP = "32bit-time"

PACKAGES:remove = "edid-decode"

do_install:append() {
    rm -f ${D}${bindir}/edid-decode
}
