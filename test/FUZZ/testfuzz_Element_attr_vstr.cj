// 3rd_party_lib:html4cj/build/html4cj
from html4cj import html4cj.*
from fuzz import fuzz.*

var returnFlag: Int32 = 0

func fuzz_Element_attr_vstr(dp: DataProvider): Int32 {
    let ele:Element = Element("Element")
    //  public func attr(attributeKey: String, attributeValue: String): Element
    try {
        ele.attr(dp.consumeString(1),dp.consumeString(2))
    } catch (e1: Exception) {
        returnFlag = 1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_Element_attr_vstr).startFuzz()

    return 0
}
