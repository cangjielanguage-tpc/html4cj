// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class CDataNodeCloneTest {
    let strAll1: String =
        "TextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNode"

    @TestCase
    func cDataNodeClone01(): Unit {
        var cDataNode: CDataNode = CDataNode("")
        var cDataNode1: CDataNode = cDataNode.clone()
        @Assert(refEq(cDataNode, cDataNode1), false)
        @Assert(cDataNode.text(), "")
        @Assert(cDataNode1.text(), "")
    }

    @TestCase
    func cDataNodeClone02(): Unit {
        var cDataNode: CDataNode = CDataNode(" ")
        var cDataNode1: CDataNode = cDataNode.clone()
        @Assert(refEq(cDataNode, cDataNode1), false)
        @Assert(cDataNode.text(), " ")
        @Assert(cDataNode1.text(), " ")
    }

    @TestCase
    func cDataNodeClone03(): Unit {
        var cDataNode: CDataNode = CDataNode(strAll1)
        var cDataNode1: CDataNode = cDataNode.clone()
        @Assert(refEq(cDataNode, cDataNode1), false)
        @Assert(cDataNode.text(), strAll1)
        @Assert(cDataNode1.text(), strAll1)
    }

    @TestCase
    func cDataNodeClone04(): Unit {
        var cDataNode: CDataNode = CDataNode("~!@#$%^&*(){}><asdasadsdadas")
        var cDataNode1: CDataNode = cDataNode.clone()
        @Assert(refEq(cDataNode, cDataNode1), false)
        @Assert(cDataNode.text(), "~!@#$%^&*(){}><asdasadsdadas")
        @Assert(cDataNode1.text(), "~!@#$%^&*(){}><asdasadsdadas")
    }
}
