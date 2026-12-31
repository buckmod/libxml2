module(
    "libxml2",
    version = "2.15.4.1",
    deps = {
        "zlib": "buckmod/zlib@1.4.0.1",
    },
    dev_deps = {
        "cxx_rules": "buckmod/rules_cpp_toolchain@0.2.1",
    },
)
