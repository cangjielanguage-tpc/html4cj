// 3rd_party_lib:html4cj/build/html4cj
import html4cj.*
import fuzz.fuzz.*

var returnFlag: Int32 = 0

func fuzz_Element_removeAttr(dp: DataProvider): Int32 {
    let ele:Element = Element("ElementInstance")
    //  public override func removeAttr(attributeKey: String): Element
    try {
        ele.removeAttr(dp.consumeString(2))
    } catch (e1: Exception) {
        returnFlag = 1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_Element_removeAttr).startFuzz()

    return 0
}
