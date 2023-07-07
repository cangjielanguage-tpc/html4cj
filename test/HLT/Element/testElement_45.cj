// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class NodeTest {
    @TestCase
    func testElement_45_01(): Unit {
        let cou = "<html><span><body><div><!-- a simple comment --></div><b>two</b></body></span></html>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("html").first().getOrThrow()
        let sc = str.getElementsContainingOwnText("two")
        @Assert(10,sc.toString().size)
        @Assert(sc.toString().contains("<b>two</b>"),true)
    }

    @TestCase
    func testElement_45_02(): Unit {
        let cou = "<div id=1>@#</div><div>Two</div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsContainingOwnText("@#")
        @Assert(23,sc.toString().size)
        @Assert(sc.toString().contains("@#"),true)
    }

    @TestCase
    func testElement_45_03(): Unit {
        let cou = "<div id=1>@#</div><div>Two</div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsContainingOwnText("")
        @Assert(23,sc.toString().size)
        @Assert(sc.toString().contains("@#"),true)
    }

    @TestCase
    func testElement_45_04(): Unit {
        let cou = "<div id=1>你好仓颉！【】</div><div>Two</div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsContainingOwnText("你好仓颉！【】")
        @Assert(28,sc.toString().size)
        @Assert(sc.toString().contains("好仓颉！【】"),true)
    }

    @TestCase
    func testElement_45_05(): Unit {
        let cou = "<div id=1>你好仓颉！【】</div><div>Two</div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsContainingOwnText("mvp")
        @Assert(0,sc.toString().size)
    }

    @TestCase
    func testElement_45_06(): Unit {
        let cou = "<div id=1>data-se</div><div>Two</div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsContainingOwnText("data-se")
        @Assert(28,sc.toString().size)
        @Assert(sc.toString().contains("data-se"),true)
    }

    @TestCase
    func testElement_45_07(): Unit {
        let cou = "<div id=1>/tt</div><div>Two</div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsContainingOwnText("/tt")
        @Assert(24,sc.toString().size)
        @Assert(sc.toString().contains("tt"),true)
    }
}
