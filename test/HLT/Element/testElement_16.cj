// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class NodeTest {
    @TestCase
    func testElement_16_01(): Unit {
        let cou = "<div><!-- a simple comment -->"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.prependText(" there & now >")
        @Assert(59,sc.toString().size)
        @Assert(2,sc.childNodeSize())
    }

    @TestCase
    func testElement_16_02(): Unit {
        let cou = "<div><!-- a simple comment -->"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.prependText("你好仓颉！【】")
        @Assert(sc.toString().contains("好仓颉！【】<!--"),true)
        @Assert(46,sc.toString().size)
    }

    @TestCase
    func testElement_16_03(): Unit {
        let cou = "<div><!-- a simple comment -->"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.prependText("")
        @Assert(sc.toString().contains("simple"),true)
        @Assert(37,sc.toString().size)
    }

    @TestCase
    func testElement_16_04(): Unit {
        let cou = "<div><!-- a simple comment -->"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.prependText("Hello Cang!@#$%^&*()_+:<>?|jie Lang")
        @Assert(sc.toString().contains("_+:&lt;&gt;?|jie"),true)
        @Assert(84,sc.toString().size)
    }
}
