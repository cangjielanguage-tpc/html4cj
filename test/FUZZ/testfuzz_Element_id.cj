// 3rd_party_lib:html4cj/build/html4cj
from html4cj import html4cj.*
from fuzz import fuzz.*

var returnFlag: Int32 = 0

func fuzz_Element_id(dp: DataProvider): Int32 {
    let ele:Element = Element("ElementInstance")
    //  public func id(id: String): Element
    try {
        ele.id(dp.consumeString(2))
    } catch (e1: Exception) {
        returnFlag = 1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_Element_id).startFuzz()

    return 0
}
