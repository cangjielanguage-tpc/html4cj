// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class NodeTest {
    @TestCase
    func testElement_35_01(): Unit {
        let cou = "<div style='bold'><p><p><b style></b></p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsByAttributeValueNot("style", "bold")
        @Assert(sc.toString().contains("<p><b style></b></p>"),true)
        @Assert(42,sc.toString().size)
    }

    @TestCase
    func testElement_35_02(): Unit {
        let cou = "<div STYLE='你好仓颉！【】'><p><p><b style></b></p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsByAttributeValueNot("STYLE", "你好仓颉！【】")

        @Assert(sc.toString().contains("<p><b style></b></p>"),true)
        @Assert(42,sc.toString().size)
    }

    @TestCase
    func testElement_35_03(): Unit {
        let cou = "<div STYLE='你好仓颉！【】'><p><p><b style></b></p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        var returntag = -1
        try {
            str.getElementsByAttributeValueNot("", "你好仓颉！【】")
        } catch (e: Exception) {
            @Assert(e.toString().contains("Exception: String must not be empty"), true)
            returntag = 1
        }
        @Assert(1,returntag)
    }

    @TestCase
    func testElement_35_04(): Unit {
        let cou = "<div STYLE='你好仓颉！【】'><p><p><b style></b></p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        var returntag = -1
        try {
            str.getElementsByAttributeValueNot("STYLE", "")
        } catch (e: Exception) {
            @Assert(e.toString().contains("Exception: String must not be empty"), true)
            returntag = 1
        }
        @Assert(1,returntag)
    }

    @TestCase
    func testElement_35_05(): Unit {
        let cou = "<div STYLE='你好仓颉！【】'><p><p><b style></b></p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsByAttributeValueNot("SE", "你好仓颉！【】")
        @Assert(102,sc.toString().size)
    }

    @TestCase
    func testElement_35_06(): Unit {
        let cou = "<div STYLE='你好仓颉！【】'><p><p><b style></b></p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsByAttributeValueNot("STYLE", "你好")
        @Assert(sc.toString().contains("<div style=\"你好仓颉！【】\">"),true)
        @Assert(102,sc.toString().size)
    }

    @TestCase
    func testElement_35_07(): Unit {
        let cou = "<div data-STYLE='你好仓颉！【】'><p><p><b style></b></p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsByAttributeValueNot("data-STYLE", "你好仓颉！【】")
        @Assert(sc.toString().contains("style></b>"),true)
        @Assert(42,sc.toString().size)
    }

    @TestCase
    func testElement_35_08(): Unit {
        let cou = "<div /OP='/TT'><p><p><b style></b></p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsByAttributeValueNot("/OP", "/TT")
        @Assert(sc.toString().contains("style></b></p>"),true)
        @Assert(95,sc.toString().size)
    }
}
