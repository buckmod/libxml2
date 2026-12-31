http_archive(
    name = "source",
    urls = ["https://codeload.github.com/GNOME/libxml2/tar.gz/refs/tags/v2.15.4"],
    sha256 = "bb01bd9ac9a7403f9706816fd6d3e7888041d32b0211075feb20e755d2a9f29d",
    strip_prefix = "libxml2-2.15.4",
    type = "tar.gz",
    sub_targets = {
        "lib": [
            "HTMLparser.c",
            "HTMLtree.c",
            "SAX2.c",
            "buf.c",
            "c14n.c",
            "catalog.c",
            "chvalid.c",
            "debugXML.c",
            "dict.c",
            "encoding.c",
            "entities.c",
            "error.c",
            "globals.c",
            "hash.c",
            "list.c",
            "parser.c",
            "parserInternals.c",
            "pattern.c",
            "relaxng.c",
            "schematron.c",
            "threads.c",
            "tree.c",
            "uri.c",
            "valid.c",
            "xinclude.c",
            "xlink.c",
            "xmlIO.c",
            "xmlmemory.c",
            "xmlmodule.c",
            "xmlreader.c",
            "xmlregexp.c",
            "xmlsave.c",
            "xmlschemas.c",
            "xmlschemastypes.c",
            "xmlstring.c",
            "xmlwriter.c",
            "xpath.c",
            "xpointer.c",
        ],
        "include": ["include"],
        "test_testapi": ["testapi.c"],
        "test_testchar": ["testchar.c"],
        "test_testdict": ["testdict.c"],
        "test_testlimits": ["testlimits.c"],
        "test_testparser": ["testparser.c"],
        "test_testrecurse": ["testrecurse.c"],
        "test_testcatalog": ["testcatalog.c"],
    },
    visibility = ["//tests:"],
)

cxx_genrule(
    name = "config",
    outs = {
        "public": ["include"],
        "private": ["private"],
    },
    cmd = """
        set -eu
        # Enable the Buckmod zlib binding in the public header before CMake probes the host.
        cp -R "$(location :source)" "$TMP/src"
        chmod u+w "$TMP/src/include/libxml"
        sed -i 's/@WITH_ZLIB@/1/' "$TMP/src/include/libxml/xmlversion.h.in"
        cmake -S "$TMP/src" -B "$TMP/build" -DCMAKE_C_COMPILER="$(cc)" \
            -DCMAKE_C_FLAGS="$(cppflags) $(cflags)" \
            -DLIBXML2_WITH_TESTS=OFF -DLIBXML2_WITH_PROGRAMS=OFF -DLIBXML2_WITH_ZLIB=OFF
        mkdir -p "$OUT/include" "$OUT/private"
        cp "$TMP/build/config.h" "$OUT/private/"
        mkdir -p "$OUT/include/libxml"
        cp "$TMP/build/libxml/xmlversion.h" "$OUT/include/libxml/"
    """,
)

prebuilt_cxx_library(
    name = "headers",
    header_only = True,
    header_dirs = [":source[include]", ":config[public]"],
)

prebuilt_cxx_library(
    name = "internal",
    header_only = True,
    header_dirs = [":config[private]"],
    visibility = ["//tests:"],
)

bindable_alias(
    name = "zlib",
    actual = "zlib//:zlib",
)

cxx_library(
    name = "xml2",
    srcs = [":source[lib]"],
    deps = [":internal"],
    exported_linker_flags = ["-lm", "-ldl", "-pthread"],
    exported_deps = [":headers", ":zlib"],
    linker_flags = ["-Wl,--as-needed", "-Wl,-rpath,$ORIGIN", "-Wl,-z,defs"],
    soname = "libxml2.so.16",
    visibility = ["PUBLIC"],
)
