def register_tests():
    for name in [
        "testapi",
        "testchar",
        "testdict",
        "testlimits",
        "testparser",
        "testrecurse",
        "testcatalog",
    ]:
        native.cxx_binary(
            name = name + "_bin",
            srcs = ["//:source[test_" + name + "]"],
            deps = ["//:xml2", "//:internal"],
            link_style = "static_pic",
        )
        native.sh_test(
            name = name,
            test = "run.sh",
            args = ["$(location :" + name + "_bin)", "$(location //:source)"],
        )
