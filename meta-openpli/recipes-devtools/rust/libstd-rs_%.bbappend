do_compile:prepend() {
    export RUSTC_BOOTSTRAP="1"

    TARGET_JSON="${WORKDIR}/rust-targets/${RUST_TARGET_SYS}.json"

    if [ -f "${TARGET_JSON}" ]; then
        grep -q '"llvm-abiname"' "${TARGET_JSON}" || \
            sed -i '/"arch"[[:space:]]*:[[:space:]]*"mips"/a\    "llvm-abiname": "o32",' "${TARGET_JSON}"
    fi
}

do_install () {
    mkdir -p ${D}${rustlibdir}

    # Cargo 1.100 stores build-script outputs in build/<crate>/<hash>/out.
    rm -f ${B}/target/${RUST_TARGET_SYS}/${BUILD_DIR}/build/*/*/out/*.d
    cp ${B}/target/${RUST_TARGET_SYS}/${BUILD_DIR}/build/*/*/out/* ${D}${rustlibdir}
}
