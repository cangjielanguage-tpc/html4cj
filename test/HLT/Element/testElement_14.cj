// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class NodeTest {
    @TestCase
    func testElement_14_01(): Unit {
        let cou = "<div><!-- a simple comment -->"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.prependElement("se")
        @Assert("<se></se>",sc.toString())
        @Assert(0,sc.childNodeSize())
    }

    @TestCase
    func testElement_14_02(): Unit {
        let cou = "<div><!-- a simple comment -->"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.prependElement("中国心")
        @Assert("<中国心></中国心>",sc.toString())
        @Assert(0,sc.childNodeSize())
    }

    @TestCase
    func testElement_14_03(): Unit {
        let cou = "<div><!-- a simple comment -->"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        var returntag = -1
        try {
            str.prependElement("")
        } catch (e: Exception) {
            @Assert(e.toString().contains("String must not be empty"), true)
            returntag = 1
        }
        @Assert(1,returntag)
    }

    @TestCase
    func testElement_14_04(): Unit {
        let cou = "<div><!-- a simple comment -->"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.prependElement("@￥%")
        @Assert("<@￥%></@￥%>",sc.toString())
        @Assert(0,sc.childNodeSize())
    }
}
