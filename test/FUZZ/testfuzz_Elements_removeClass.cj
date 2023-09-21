// 3rd_party_lib:html4cj/build/html4cj
from html4cj import html4cj.*
from std import collection.*
from fuzz import fuzz.*

var returnFlag: Int32 = 0
let ins_1: Elements = Elements()
func fuzz_Elements_removeClass(dp: DataProvider): Int32 {
    //  public func removeClass(className: String): Elements
    try {
        ins_1.removeClass(dp.consumeString(2))
    } catch (e1: Exception) {
        returnFlag = 1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_Elements_removeClass).startFuzz()

    return 0
}
