// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class NodeTest {
    @TestCase
    func testElement_29_01(): Unit {
        let cou = "<html><span><body><div><!-- a simple comment --></div><b>two</b></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("html").first().getOrThrow()
        var returntag = -1
        try {
            str.getElementsByTag("")
        } catch (e: Exception) {
            @Assert(e.toString().contains("String must not be empty"), true)
            returntag = 1
        }
        @Assert(1,returntag)
    }

    @TestCase
    func testElement_29_02(): Unit {
        let cou = "<html><span><body><div><!-- a simple comment --></div><b>two</b></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("html").first().getOrThrow()
        let sc = str.getElementsByTag("span")
        @Assert(sc.toString().contains("</div><b>two</b></span>"),true)
        @Assert(66,sc.toString().size)
    }

    @TestCase
    func testElement_29_03(): Unit {
        let cou = "<html><span><body><中国><!-- a simple comment --></中国><b>two</b></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("html").first().getOrThrow()
        let sc = str.getElementsByTag("中国")
        @Assert(0,sc.toString().size)
    }

    @TestCase
    func testElement_29_04(): Unit {
        let cou = "<html><span><body><￥%><!-- a simple comment --></￥%><b>two</b></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("html").first().getOrThrow()
        let sc = str.getElementsByTag("￥%")
        @Assert(0,sc.toString().size)
    }

    @TestCase
    func testElement_29_05(): Unit {
        let cou = "<html><span><body><￥%><!-- a simple comment --></￥%><b>two</b></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("body").first().getOrThrow()
        let sc = str.getElementsByTag("￥%")
        @Assert(0,sc.toString().size)
    }

    @TestCase
    func testElement_29_06(): Unit {
        let cou = "<html><span><body><中国><!-- a simple comment --></中国><b>two</b></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("body").first().getOrThrow()
        let sc = str.getElementsByTag("中国")
        @Assert(0,sc.toString().size)
        let sc1 = str.getElementsByTag("see")
        @Assert(sc.toString(),"")
        @Assert(0,sc1.toString().size)
    }
}
