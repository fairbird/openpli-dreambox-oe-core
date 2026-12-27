include python3-package-split.inc

do_install:append() {
	if [ "${TARGET_ARCH}" = "mipsel" ]; then
		bindings="${D}${PYTHON_SITEPACKAGES_DIR}/cryptography/hazmat/bindings"
		module="${bindings}/_rust.abi3t-mips-linux-gnu.so"
		alias="${bindings}/_rust.abi3t-mipsel-linux-gnu.so"

		if [ -f "$module" ] && [ ! -e "$alias" ]; then
			ln -s "$(basename "$module")" "$alias"
		fi
	fi
}
