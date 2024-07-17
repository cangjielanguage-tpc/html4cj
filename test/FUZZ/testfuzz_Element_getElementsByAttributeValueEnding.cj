// 3rd_party_lib:html4cj/build/html4cj
import html4cj.*
import fuzz.fuzz.*

var returnFlag: Int32 = 0
let ele:Element = Element("ElementInstance")

func fuzz_Element_getElementsByAttributeValueEnding(dp: DataProvider): Int32 {
    //  public func getElementsByAttributeValueEnding(key: String, valueSuffix: String): Elements
    try {
        ele.getElementsByAttributeValueEnding(dp.consumeString(2),dp.consumeString(2))
    } catch (e1: Exception) {
        returnFlag = 1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_Element_getElementsByAttributeValueEnding).startFuzz()

    return 0
}
