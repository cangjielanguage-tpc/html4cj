// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class NodeTest {
    @TestCase
    func testElement_10_01(): Unit {
        let cou = "<html><span><body><￥%><!-- a simple comment --></￥%></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("html").first().getOrThrow()
        let sc = str.selectFirst(TestEvaluator())
        @Assert(sc.toString().contains("<span>&lt;￥%&gt;<!-- a simple comment --><!--/￥%--></span>"),true)
        @Assert(sc.toString().size,113)
    }

    @TestCase
    func testElement_10_02(): Unit {
        let cou = "<html><span><body><￥%><!-- a simple comment --></￥%></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("html").first().getOrThrow()
        var returntag = -1
        try {
            str.expectFirst("")
        } catch (e: Exception) {
            @Assert(e.toString().contains("Exception: String must not be empty"), true)
            returntag = 1
        }
        @Assert(1,returntag)
    }

    @TestCase
    func testElement_10_03(): Unit {
        let cou = "<html><span><body><￥%><!-- a simple comment --></￥%></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("html").first().getOrThrow()
        var returntag = -1
        try {
            str.expectFirst("se")
        } catch (e: Exception) {
            @Assert(e.toString().contains("No elements matched the query 'se' on element 'html'."), true)
            returntag = 1
        }
        @Assert(1,returntag)
    }

    @TestCase
    func testElement_10_04(): Unit {
        let cou = "<html><span><body><￥%><!-- a simple comment --></￥%></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("html").first().getOrThrow()
        var returntag = -1
        try {
            str.expectFirst("￥%")
        } catch (e: Exception) {

            @Assert(e.toString().contains("Could not parse query '￥%': unexpected token at '￥%'"), true)
            returntag = 1
        }
        @Assert(1,returntag)
    }

    @TestCase
    func testElement_10_05(): Unit {
        let cou = "<html><span><body><中国><!-- a simple comment --></中国></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("html").first().getOrThrow()
        var returntag = -1
        try {
            str.expectFirst("中国")
        } catch (e: Exception) {
            @Assert(e.toString().contains("No elements matched the query '中国' on element 'html'."), true)
            returntag = 1
        }
        @Assert(1,returntag)
    }
}
class TestEvaluator <: Evaluator {
    init() {
        super()
    }

    public override func matches(root: ?Element, element: Element): Bool {
        if (element is Element) {}
        match (root) {
            case Some(v) =>
                if (v.toString().isEmpty()) {
                    return true
                }
                return true
            case None => return false
        }
    }

    public func toString(): String {
        return ""
    }
}
