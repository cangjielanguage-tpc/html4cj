// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*
from std import regex.*

@Test
public class NodeTest {
    @TestCase
    func testElement_60_01(): Unit {
        let cou = "<html><span><body><div><!-- a simple comment -->One</div><b> two </b></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("html").first().getOrThrow()
        let sc = str.shallowClone()
        @Assert(13,sc.toString().size)
        @Assert(sc.toString().contains("<html></html>"),true)
    }

    @TestCase
    func testElement_60_02(): Unit {
        let cou = "<html><span><body><div><!-- a simple comment -->One</div><b> two </b></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("b").first().getOrThrow()
        let sc = str.shallowClone()
        @Assert(7,sc.toString().size)
        @Assert(sc.toString().contains("<b></b>"),true)
    }

    @TestCase
    func testElement_60_03(): Unit {
        let cou = "<html><span><body><div><!-- a simple comment -->One</div><b> two </b></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("b").first().getOrThrow()
        let sc = str.traverse(TestNodeVisitor(ArrayList<Int64>()))
        @Assert(12,sc.toString().size)
        @Assert(sc.toString().contains("<b> two </b>"),true)
    }

    @TestCase
    func testElement_60_04(): Unit {
        let cou = "<html><span><body><div><!-- a simple comment -->One</div><b> two </b></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("b").first().getOrThrow()
        let sc = str.filter(TestNodeFilter())
        @Assert(12,sc.toString().size)
        @Assert(sc.toString().contains("<b> two </b>"),true)
    }
}
class TestNodeVisitor <: NodeVisitor {
    var cour: ArrayList<Int64>

    public init(cour: ArrayList<Int64>) {
        this.cour = cour
    }
    public override func head(node: Node, depth: Int64): Unit {
        if (node is Element) {}
        cour.append(depth)
    }

    public override func tail(node: Node, depth: Int64): Unit {
        if (node is Element) {}
        cour.append(depth)
    }
}

class TestNodeFilter <: NodeFilter {
    public override func head(node: Node, depth: Int64): FilterResult {
        if (node is Element) {
            if (depth < 0) {
                return FilterResult.STOP
            }
        }
        return FilterResult.CONTINUE
    }

    public override func tail(node: Node, depth: Int64): FilterResult {
        if (node is Element) {
            if (depth < 0) {
                return FilterResult.STOP
            }
        }
        return FilterResult.CONTINUE
    }
}
