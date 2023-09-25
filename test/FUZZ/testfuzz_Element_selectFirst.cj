// 3rd_party_lib:html4cj/build/html4cj
from html4cj import html4cj.*
from fuzz import fuzz.*

var returnFlag: Int32 = 0
let ele:Element = Element("ElementInstance")

func fuzz_Element_selectFirst(dp: DataProvider): Int32 {
    //  public func selectFirst(cssQuery: String): ?Element
    try {
        ele.selectFirst(dp.consumeString(2))
    } catch (e1: Exception) {
        returnFlag = 1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_Element_selectFirst).startFuzz()

    return 0
}
