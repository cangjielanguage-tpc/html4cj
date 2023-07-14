// 3rd_party_lib:html4cj/build/html4cj
// 3rd_party_lib_ohos:html4cj/build/aarch64-linux-ohos/html4cj
//dependence:../util_test/createsourcedata.cj
from html4cj import html4cj.*
from std import unittest.*
from std import collection.*

/*
   public override func baseUri(): String
   public override func absUrl(key: String): String
 */
@Test
public class LeafNodeTest {
    let sourceDataIns: SourceData = SourceData()
    var strRes: String = ""
    var htmlStr: String = "<div id=1>Text_1 <p>One</p> Text 2 <p>Two <p>Three <p type=\"text\" <span> span_text </span> testElements_textNodes> </div>"
    var returnFlag: Int64 = 0

    @TestCase
    func testLeafNode_baseUri_01(): Unit {
        let doc: Document = Html4cj.parse(htmlStr)
        let els_1: Elements = doc.select("div")
        strRes = els_1.outerHtml()
        var ele_Res: ArrayList<TextNode> = els_1.textNodes()
        @Assert(ele_Res.size,2)
        // println("strRes:12> ${ele_Res.toString()}")
        var node_1:LeafNode = ele_Res[0]
        strRes = node_1.absUrl("text")
        @Assert(sourceDataIns.parseString(strRes),"")
        strRes = node_1.baseUri()
        @Assert(sourceDataIns.parseString(strRes),"")  // 同java
        node_1.attr("text","new Value")
        strRes = node_1.absUrl("text")
        @Assert(sourceDataIns.parseString(strRes),"")
        strRes = node_1.baseUri()
        @Assert(sourceDataIns.parseString(strRes),"")
    }


    @TestCase
    func testLeafNode_baseUri_02(): Unit {
        htmlStr = "<div id=1><p>One</p> Text 2 <script>script_data</script><noscript> data_noscript</noscript> <p type=\"text\" <span> span_text </span> testElements_dataNodes> <style><b>innerData 你礼貌吗？</b></style> outerData </div>"
        let doc: Document = Html4cj.parse(htmlStr)
        let els_1: Elements = doc.select("div,p,script,noscript,span,style")
        var ele_Res: ArrayList<DataNode> = els_1.dataNodes()
        // println("strRes:21> ${ele_Res.toString()}")
        @Assert(sourceDataIns.parseString(ele_Res.toString(),false),"[script_data, <b>innerData 你礼貌吗？</b>]")
        var node_1:LeafNode = ele_Res[0]
        try {
            strRes = node_1.absUrl(" ")
        }catch (e1:Exception) {
            println("e1:> ${e1.toString()}")
            returnFlag = 1
        }
        strRes = node_1.attr("data")
        @Assert(sourceDataIns.parseString(strRes,false),"")
        @Assert(returnFlag ,0)
    }
}
