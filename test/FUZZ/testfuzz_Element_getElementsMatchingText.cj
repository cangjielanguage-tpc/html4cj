// 3rd_party_lib:html4cj/build/html4cj
from html4cj import html4cj.*
from fuzz import fuzz.*

var returnFlag: Int32 = 0
let ele:Element = Element("ElementInstance")

func fuzz_Element_getElementsMatchingText(dp: DataProvider): Int32 {
    //  public func getElementsMatchingText(regex: String): Elements
    try {
        ele.getElementsMatchingText(dp.consumeString(2))
    } catch (e1: Exception) {
        returnFlag = 1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_Element_getElementsMatchingText).startFuzz()

    return 0
}
