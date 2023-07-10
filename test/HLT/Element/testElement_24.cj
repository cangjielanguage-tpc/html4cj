// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class NodeTest {
    @TestCase
    func testElement_24_01(): Unit {
        let cou = "<html><span><body><￥%><!-- a simple comment --></￥%></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("html").first().getOrThrow()
        let sc = str.siblingElements()
        @Assert("",sc.toString())
    }

    @TestCase
    func testElement_24_02(): Unit {
        let cou = "<html><span><body><￥%><!-- a simple comment --></￥%></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("span").first().getOrThrow()
        let sc = str.siblingElements()
        @Assert("",sc.toString())
    }

    @TestCase
    func testElement_24_03(): Unit {
        let cou = "<html><span><body><os><!-- a simple comment --></os></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("os").first().getOrThrow()
        let sc = str.siblingElements()
        @Assert("",sc.toString())
    }

    @TestCase
    func testElement_24_04(): Unit {
        let cou = "<html><span><body><os><!-- a simple comment --></os></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("os").first().getOrThrow()
        let sc = str.nextElementSibling()
        @Assert("None",sc.toString())
    }

    @TestCase
    func testElement_24_05(): Unit {
        let cou = "<html><span><body><￥%><!-- a simple comment --></￥%></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("html").first().getOrThrow()
        let sc = str.nextElementSibling()
        @Assert("None",sc.toString())
    }

    @TestCase
    func testElement_24_06(): Unit {
        let cou = "<html><span><body><￥%><!-- a simple comment --></￥%></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("span").first().getOrThrow()
        let sc = str.nextElementSibling()
        @Assert("None",sc.toString())
    }
}
