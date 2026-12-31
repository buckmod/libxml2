# libxml2 for Buck2

`libxml2//:xml2` provides XML and HTML parsing with XPath, schemas and gzip support. CMake configures the target headers. The `buckmod.libxml2//:zlib` binding supplies compression through Buckmod.
The port fetches [upstream 2.15.4](https://github.com/GNOME/libxml2/tree/v2.15.4) by SHA-256.

## Use in a Buckmod workspace

```sh
./buckmod add buckmod/libxml2@2.15.4.1 --yes
```

Use the alias declared in `MODULE.bzl` in your target's `deps`.
For example, `"libxml2": "buckmod/libxml2@2.15.4.1"` makes `"libxml2//:xml2"` available.

## Verify on Linux x86-64

The upstream API, catalog, character, dictionary, limit, parser and recursion tests run from the source tree to find their fixtures. The consumer verifies zlib support.

```sh
./buck2 mod check
./buck2 test //tests: -c cxx.compiler=clang
./buck2 test //tests: -c cxx.compiler=gcc
tests/consumer.sh
```

The standalone project uses the compilers under `/usr`. The consumer builds a separate workspace and checks both `static_pic` and `shared` linkage.
