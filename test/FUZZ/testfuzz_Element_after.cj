// 3rd_party_lib:html4cj/build/html4cj
from html4cj import html4cj.*
from fuzz import fuzz.*

var returnFlag: Int32 = 0

func fuzz_Element_after(dp: DataProvider): Int32 {
    let ele:Element = Element("Element")
    //  public override func after(html: String): Element
    try {
        ele.after(dp.consumeString(2))
    } catch (e1: Exception) {
        returnFlag = 1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_Element_after).startFuzz()

    return 0
}
