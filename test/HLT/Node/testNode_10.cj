// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class NodeTest {
    @TestCase
    func testNode_10_01(): Unit {
        var doc = Soup4cj.parse("<p>One <b>two</b> three</p>")
        var str = doc.select("b").first().getOrThrow()
        str.wrap("CSEEE")
        @Assert("<b>two</b>",str.toString())
    }

    @TestCase
    func testNode_10_02(): Unit {
        var returntag = -1
        var doc = Soup4cj.parse("<p>One <b>two</b> three</p>")
        var str = doc.select("b").first().getOrThrow()
        str.wrap("你好仓颉！【】")
        @Assert("<b>two</b>",str.toString())
        str.wrap("$%#")
        @Assert("<b>two</b>",str.toString())
        str.wrap("<input value='one' /><textarea>two</textarea>")
        @Assert("<b>two</b>",str.toString())

        try {
            str.wrap("")
        } catch (e: Exception) {
            @Assert(e.toString().contains("Exception: String must not be empty"), true)
            returntag = 1
        }
        @Assert(1,returntag)
    }

    @TestCase
    func testNode_10_03(): Unit {
        var doc = Soup4cj.parse("<p>One <em>four</em><b>two</b> three</p>")
        var str = doc.select("b").first().getOrThrow()
        str.unwrap().getOrThrow()
        @Assert("<b></b>",str.toString())
    }

    @TestCase
    func testNode_10_04(): Unit {
        var returntag = -1
        var tag: Tag = Tag.valueOf("div")
        var noBase: Element = Element(tag, "")
        noBase.attr("FOO", "DE")
        try {
            noBase.unwrap()
        } catch (e: Exception) {
            @Assert(e.toString().contains("Exception: Object must not be null"), true)
            returntag = 1
        }
        @Assert(1,returntag)
    }
}
