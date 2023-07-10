// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*
from std import regex.*

@Test
public class NodeTest {
    @TestCase
    func testElement_47_01(): Unit {
        let cou = "<html><span><body><div><!-- a simple comment -->One</div><b>two</b></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("html").first().getOrThrow()
        let sc = str.getAllElements()
        @Assert(351,sc.toString().size)
        @Assert(sc.toString().contains("</div><b>two</b></span>"),true)
    }

    @TestCase
    func testElement_47_02(): Unit {
        let cou = "<html><span><body><div><!-- a simple comment -->One</div><b>two</b></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("span").first().getOrThrow()
        let sc = str.getAllElements()
        @Assert(123,sc.toString().size)
        @Assert(sc.toString().contains("<!-- a simple comment -->One"),true)
    }

    @TestCase
    func testElement_47_03(): Unit {
        let cou = "<html><span><body><div><!-- a simple comment -->One</div><b>two</b></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("body").first().getOrThrow()
        let sc = str.getAllElements()
        @Assert(212,sc.toString().size)
        @Assert(sc.toString().contains("</div><b>two</b></span>"),true)
    }

    @TestCase
    func testElement_47_04(): Unit {
        let cou = "<html><span><body><div><!-- a simple comment -->One</div><b>two</b></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("html").first().getOrThrow()
        let sc = str.text()
        @Assert(7,sc.toString().size)
        @Assert(sc.toString().contains("One two"),true)
    }

    @TestCase
    func testElement_47_05(): Unit {
        let cou = "<html><span><body><div><!-- a simple comment -->One</div><b>two</b></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("span").first().getOrThrow()
        let sc = str.text()
        @Assert(7,sc.toString().size)
        @Assert(sc.toString().contains("One two"),true)
    }

    @TestCase
    func testElement_47_06(): Unit {
        let cou = "<html><span><body><div><!-- a simple comment -->One</div><b>two</b></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.text()
        @Assert(3,sc.toString().size)
        @Assert(sc.toString().contains("One"),true)
    }
}
