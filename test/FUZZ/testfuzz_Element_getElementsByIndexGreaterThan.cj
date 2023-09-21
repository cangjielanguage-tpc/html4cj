// 3rd_party_lib:html4cj/build/html4cj
from html4cj import html4cj.*
from fuzz import fuzz.*
from std import collection.*


var returnFlag: Int32 = 0
let ele:Element = Element("ElementInstance")
let eleArrL:ArrayList<Node> = getDataBase()

func getDataBase():ArrayList<Node>{
    var eleArrL:ArrayList<Node> = ArrayList<Node>()
    for(i in 0..3){
      eleArrL.append(Element(Tag.valueOf("Tag${i+1}"),"",None))
    }
    return eleArrL
}

func fuzz_Element_getElementsByIndexGreaterThan(dp: DataProvider): Int32 {
    ele.insertChildren(0,eleArrL)
    //  public func getElementsByIndexGreaterThan(index: Int64): Elements
    try {
        ele.getElementsByIndexGreaterThan(dp.consumeInt64())
    } catch (e1: Exception) {
        returnFlag = 1
    }
    return returnFlag
}

main() {
    Fuzzer(fuzz_Element_getElementsByIndexGreaterThan).startFuzz()

    return 0
}
