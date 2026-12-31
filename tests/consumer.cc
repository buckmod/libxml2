#include <libxml/parser.h>

int main() {
    auto* doc = xmlReadMemory("<db/>", 5, nullptr, nullptr, XML_PARSE_NONET);
    if (!doc) return 1;
    xmlFreeDoc(doc);
    return !xmlHasFeature(XML_WITH_ZLIB);
}
