// 3rd_party_lib:html4cj/build/html4cj
import html4cj.*
import fuzz.fuzz.*

var returnFlag: Int32 = 0
let ele:Element = Element("ElementInstance")

func fuzz_Element_getElementsByAttribute(dp: DataProvider): Int32 {
    //  public func getElementsByAttribute(key: String): Elements
    try {
        ele.getElementsByAttribute(dp.consumeString(2))
    } catch (e1: Exception) {
        returnFlag = 1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_Element_getElementsByAttribute).startFuzz()

    return 0
}
