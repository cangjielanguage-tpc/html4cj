// 3rd_party_lib:html4cj/build/html4cj
from html4cj import html4cj.*
from fuzz import fuzz.*

var returnFlag: Int32 = 0

func fuzz_Element_addClass(dp: DataProvider): Int32 {
    let ele:Element = Element("Element")
    //  public func addClass(className: String): Element
    try {
        ele.addClass(dp.consumeString(2))
    } catch (e1: Exception) {
        returnFlag = 1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_Element_addClass).startFuzz()

    return 0
}
