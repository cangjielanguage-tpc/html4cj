// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
//dependence:../util_test/createsourcedata.cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

/*
   public func filter(nodeFilter: NodeFilter): Elements
 */
@Test
public class ElementsTest {
    let sourceDataIns: SourceData = SourceData()
    var strRes: String = ""
    var htmlStr: String = "<form> text:<input type=\"text\"> <textarea id=\"area\" cols=\"30\" rows=\"10\"></textarea> <form action=\"\" method=\"get\"> button:<input type=\"button\" value=\"val_button\"> </form> </form>"
    var returnFlag: Int64 = -1

    @TestCase
    func testElements_filter_01(): Unit {
        let sb: StringBuilder = StringBuilder() 
        var doc: Document = Soup4cj.parse(htmlStr)
        let headFunc: filterFunc = {
            node, depth =>
            sb.append("<").append("${node.nodeName()}${depth}_$head$").append(">")
            return FilterResult.CONTINUE
        }

        let tailFunc: filterFunc = {
            node, depth =>
            sb.append("|>").append("${node.nodeName()}${depth}_$tail$").append("<|")
            return if ("textarea" == node.nodeName()) {
                FilterResult.STOP
            } else {
                FilterResult.CONTINUE
            }
        }

        let filter = MyNodeFilter(headFunc, tailFunc)
        doc.select("form > input:first-child").filter(filter)
        strRes = sb.toString()
        // println("strRes:13> ${strRes}")
        @Assert(sourceDataIns.parseString(strRes,false),"<input0_$head$>|>input0_$tail$<|")
    }

}

type filterFunc = (Node, Int64) -> FilterResult
class MyNodeFilter <: NodeFilter {
    let headFunc: filterFunc
    let tailFunc: filterFunc
    init(headFunc: filterFunc, tailFunc: filterFunc) {
        this.headFunc = headFunc
        this.tailFunc = tailFunc
    }
    public override func head(node: Node, depth: Int64): FilterResult {
        return headFunc(node, depth)
    }
    public override func tail(node: Node, depth: Int64): FilterResult {
        return tailFunc(node, depth)
    }
}
