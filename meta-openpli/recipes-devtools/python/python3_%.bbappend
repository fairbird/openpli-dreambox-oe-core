FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI += "file://use-legacy-path-for-pycs.patch"

SRC_URI:remove = "file://CVE-2026-11940.patch \
                  file://CVE-2026-11972.patch \
                  file://CVE-2026-4360.patch \
"

PACKAGECONFIG = "readline gdbm ${@bb.utils.filter('DISTRO_FEATURES', 'lto', d)}"

# The distributions build with -Os, which slows down the interpreter considerably. Together with
# profile guided optimization it needs about a third less time.
FULL_OPTIMIZATION:class-target = "-O2 ${DEBUG_LEVELFLAG}"
PACKAGECONFIG:append:class-target = "${@bb.utils.contains('MACHINE_FEATURES', 'qemu-usermode', ' pgo', '', d)}"
# GCC 16 creates branches out of range with atomic profile counters on MIPS.
CACHED_CONFIGUREVARS:append:mipsarch = " ax_cv_check_cflags___fprofile_update_atomic=no"

inherit python3-dir

FILES:${PN}-src += " \
    ${libdir}/${PYTHON_DIR}/*.py \
    ${libdir}/${PYTHON_DIR}/*/*.py \
    ${libdir}/${PYTHON_DIR}/*/*/*.py \
    ${libdir}/${PYTHON_DIR}/*/*/*/*.py \
    ${libdir}/${PYTHON_DIR}/*/*/*/*/*.py \
    ${libdir}/${PYTHON_DIR}/*/*/*/*/*/*.py \
    "

# for importlib patch
# add dummy __pycache__ files to make rm happy later...
do_install:prepend() {
    mkdir -p ${D}${libdir}/python${PYTHON_MAJMIN}/__pycache__
    touch ${D}${libdir}/python${PYTHON_MAJMIN}/__pycache__/_sysconfigdata.cpython
    mkdir -p ${D}${libdir}/python${PYTHON_MAJMIN}/test/__pycache__
    touch ${D}${libdir}/python${PYTHON_MAJMIN}/test/__pycache__/test_range.cpython
    touch ${D}${libdir}/python${PYTHON_MAJMIN}/test/__pycache__/test_xml_etree.cpython
}

# hide compile warnings
do_install:append() {
    if [ -e ${D}/usr/lib/${PYTHON_DIR}/test ]; then
      rm -rf ${D}/usr/lib/${PYTHON_DIR}/test
    fi
}

python(){
    import collections, json

    filename = os.path.join(d.getVar('THISDIR'), 'python3', 'python3-manifest.json')
    # This python changes the datastore based on the contents of a file, so mark
    # that dependency.
    bb.parse.mark_dependency(d, filename)

    with open(filename) as manifest_file:
        manifest_str = manifest_file.read()
        json_start = manifest_str.find('# EOC') + 6
        manifest_file.seek(json_start)
        manifest_str = manifest_file.read()
        python_manifest = json.loads(manifest_str, object_pairs_hook=collections.OrderedDict)

    # First set RPROVIDES for -native case
    # Hardcoded since it cant be python3-native-foo, should be python3-foo-native
    pn = 'python3'
    rprovides = (d.getVar('RPROVIDES') or "").split()

    # ${PN}-misc-native is not in the manifest
    rprovides.append(pn + '-misc-native')

    for key in python_manifest:
        pypackage = pn + '-' + key + '-native'
        if pypackage not in rprovides:
              rprovides.append(pypackage)

    d.setVar('RPROVIDES:class-native', ' '.join(rprovides))

    # Then work on the target
    include_pycs = d.getVar('INCLUDE_PYCS')

    packages = d.getVar('PACKAGES').split()
    pn = d.getVar('PN')

    newpackages=[]
    for key in python_manifest:
        pypackage = pn + '-' + key

        if pypackage not in packages:
            # We need to prepend, otherwise python-misc gets everything
            # so we use a new variable
            newpackages.append(pypackage)

        # "Build" python's manifest FILES, RDEPENDS and SUMMARY
        d.setVar('FILES:' + pypackage, '')
        for value in python_manifest[key]['files']:
            d.appendVar('FILES:' + pypackage, ' ' + value)

        # Add cached files
        if include_pycs == '1':
             d.appendVar('FILES:' + pypackage, ' ' + value + 'c')

        for value in python_manifest[key]['rdepends']:
            # Make it work with or without $PN
            if '${PN}' in value:
                value=value.split('-', 1)[1]
            d.appendVar('RDEPENDS:' + pypackage, ' ' + pn + '-' + value)

        for value in python_manifest[key].get('rrecommends', ()):
            if '${PN}' in value:
                value=value.split('-', 1)[1]
            d.appendVar('RRECOMMENDS:' + pypackage, ' ' + pn + '-' + value)

        d.setVar('SUMMARY:' + pypackage, python_manifest[key]['summary'])

    # Prepending so to avoid python-misc getting everything
    packages = newpackages + packages
    d.setVar('PACKAGES', ' '.join(packages))
    d.setVar('ALLOW_EMPTY:${PN}-modules', '1')
    d.setVar('ALLOW_EMPTY:${PN}-pkgutil', '1')

    # Python 3.14: _datetime is now a static built-in module
    d.setVar('ALLOW_EMPTY:' + pn + '-datetime', '1')
}

python move_python_stdlib_bytecode() {
    import fnmatch
    import json
    import os
    import shutil

    pkgdest = d.getVar('PKGDEST')
    pn = d.getVar('PN')
    source_root = os.path.join(pkgdest, pn + '-src')

    if not os.path.isdir(source_root):
        return

    manifest_path = os.path.join(
        d.getVar('COREBASE'),
        'meta/recipes-devtools/python/python3/python3-manifest.json'
    )

    with open(manifest_path) as manifest_file:
        manifest_text = manifest_file.read()

    marker = manifest_text.find('# EOC')
    if marker < 0:
        bb.fatal('Invalid Python package manifest')

    python_manifest = json.loads(manifest_text[marker + 6:])

    bytecode_files = []

    for root, dirs, files in os.walk(source_root):
        for filename in files:
            if not filename.endswith('.pyc'):
                continue

            source = os.path.join(root, filename)
            relative = os.path.relpath(source, source_root)
            parent = os.path.dirname(relative)
            basename = os.path.basename(relative)

            if os.path.basename(parent) == '__pycache__':
                source_name = basename.split('.', 1)[0] + '.py'
                source_relative = os.path.join(
                    os.path.dirname(parent), source_name
                )
            else:
                source_relative = relative[:-1]

            source_path = '/' + source_relative.replace(os.sep, '/')
            bytecode_files.append((source, relative, source_path))

    for module, data in python_manifest.items():
        patterns = [
            d.expand(value)
            for value in data.get('files', [])
        ]

        target_root = os.path.join(pkgdest, pn + '-' + module)

        for source, relative, source_path in bytecode_files:
            matched = False

            for pattern in patterns:
                pattern = os.path.normpath(pattern)

                if fnmatch.fnmatchcase(source_path, pattern):
                    matched = True
                    break

                if not any(char in pattern for char in '*?['):
                    if not pattern.endswith('.py'):
                        if source_path.startswith(pattern.rstrip('/') + '/'):
                            matched = True
                            break

            if not matched or not os.path.exists(source):
                continue

            target = os.path.join(target_root, relative)
            os.makedirs(os.path.dirname(target), exist_ok=True)
            shutil.move(source, target)
}

PACKAGESPLITFUNCS += " move_python_stdlib_bytecode"
