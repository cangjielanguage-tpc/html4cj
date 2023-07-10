// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

public var returnTag: Int64 = -1
@Test
public class SrcRangeTest {
    @TestCase
    func testfilter_01(): Unit {
        var evaluator: testNodeVisitor = testNodeVisitor()
        var element: Element = Element("html")
        var element1: Element = Element("html1")
        evaluator.tail(element1, 11)
        @Assert(returnTag, 11)

        evaluator.head(element, 0)
        @Assert(returnTag, 0)
    }
}
public class testNodeVisitor <: NodeVisitor {
    init() {}

    public func head(node: Node, depth: Int64): Unit {
        if (node is Element) {
            if (depth < 0) {}
        }
        returnTag = depth
    }
    public func tail(node: Node, depth: Int64): Unit {
        if (node is Element) {
            if (depth < 0) {}
        }
        returnTag = depth
    }
}
