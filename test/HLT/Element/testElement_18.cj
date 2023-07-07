// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class NodeTest {
    @TestCase
    func testElement_18_01(): Unit {
        let cou = "<div><!-- a simple comment -->"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.prepend(" there & now >")
        @Assert(59,sc.toString().size)
        @Assert(2,sc.childNodeSize())
    }

    @TestCase
    func testElement_18_02(): Unit {
        let cou = "<div><!-- a simple comment -->"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.prepend("你好仓颉！【】")
        @Assert(sc.toString().contains("好仓颉！【】<!--"),true)
        @Assert(46,sc.toString().size)
    }

    @TestCase
    func testElement_18_03(): Unit {
        let cou = "<div><!-- a simple comment -->"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.prepend("")
        @Assert(sc.toString().contains("<!-- a simple"),true)
        @Assert(39,sc.toString().size)
    }

    @TestCase
    func testElement_18_04(): Unit {
        let cou = "<div><!-- a simple comment -->"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.prepend("Hello Cang!@#$%^&*()_+:<>?|jie Lang")
        @Assert(sc.toString().contains("()_+:&lt;&gt;?|jie Lang<!-- a "),true)
        @Assert(84,sc.toString().size)
    }

    @TestCase
    func testElement_18_05(): Unit {
        let cou = "<div><!-- a simple comment -->"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.prepend("<div id=\"id1\">A</div><div>B</div><div class=\"c1 c2\">C</div>")
        @Assert(sc.toString().contains("A"),true)
        @Assert(117,sc.toString().size)
    }
}
