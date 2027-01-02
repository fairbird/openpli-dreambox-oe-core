FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

PACKAGE_NO_LOCALE = "1"

SRC_URI:append = " \
        file://0001-Revert-tsdemux-Limit-the-maximum-PES-payload-size.patch \
        file://0002-Revert-tsdemux-always-take-the-seek-segment-stop-int.patch \
        file://0004-rtmp-hls-tsdemux-fix.patch \
        file://0005-rtmp-fix-seeking-and-potential-segfault.patch \
        file://0006-dvbapi5-fix-old-kernel.patch \
        file://0007-hls-main-thread-block.patch \
        file://0008-gsthlsaudiometa.patch \
        file://0009-tsdemux-cc-recovery-hls.patch \
        file://0010-dash-fix-sliding-window-seek.patch \
        file://0011-dash-expose-track-labels.patch \
        file://0012-adaptivedemux-cancel-safe-manifest-update.patch \
        file://0013-adaptivedemux-async-source-error.patch \
        file://0014-hls-time-renditions-against-one-reference.patch \
        file://0015-adaptivedemux-time-bitrate-from-first-byte.patch \
        file://0016-adaptivedemux-switch-to-new-pads-after-a-not-linked-stream.patch \
        file://0017-mpegpsdemux-avs.patch \
        file://0018-hls-one-time-reference-per-discontinuity-sequence.patch \
        file://0020-dash-live-start-and-period-changes.patch \
        file://0021-tsdemux-dts-in-blu-ray-streams.patch \
"

SRC_URI:remove = "file://0001-uvcgadget-Use-g_path_get_basename-instead-of-libc-ba.patch"

PACKAGECONFIG:remove = "rsvg openssl"

PACKAGECONFIG:append = " \
	assrender faac faad libde265 neon nettle opusparse resindvd rtmp srt \
"

EXTRA_OEMESON:remove = "-Dkate=disabled"

LDFLAGS:append:mipsarch = " -latomic"
