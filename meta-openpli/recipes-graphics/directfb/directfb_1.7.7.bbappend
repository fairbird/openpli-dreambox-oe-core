BBCLASSEXTEND = "native"
PACKAGE_ARCH := "${MACHINEBUILD}"

FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}-${PV}:"

INSANE_SKIP += "32bit-time"
TARGET_CFLAGS += "-Wa,--noexecstack"
