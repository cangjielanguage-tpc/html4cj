// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class NodeTest {
    @TestCase
    func testElement_33_01(): Unit {
        let cou = "<div data-one=1 data-two=2 id=1><p data-one=3 id=2>Text</div><div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsByAttributeStarting(" data- ")
        @Assert(sc.toString().contains("data-one=\"3\""),true)
        @Assert(110,sc.toString().size)
    }

    @TestCase
    func testElement_33_02(): Unit {
        let cou = "<div /mvp=1 data-two=2 id=1><p data-one=3 id=2>Text</div><div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsByAttributeStarting("/m")
        @Assert(0,sc.toString().size)
    }

    @TestCase
    func testElement_33_03(): Unit {
        let cou = "<div DAONE=1 data-two=2 id=1><p data-one=3 id=2>Text</div><div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsByAttributeStarting("DAONE")
        @Assert(sc.toString().contains("<div daone=\"1\" data-two=\"2\" id"),true)
        @Assert(75,sc.toString().size)
    }

    @TestCase
    func testElement_33_04(): Unit {
        let cou = "<div DAONE=1 data-two=2 id=1><p data-one=3 id=2>Text</div><div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsByAttributeStarting("op")
        @Assert(0,sc.toString().size)
    }

    @TestCase
    func testElement_33_05(): Unit {
        let cou = "<div DAONE=1 data-two=2 id=1><p data-one=3 id=2>Text</div><div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        var returntag = -1
        try {
            str.getElementsByAttributeStarting("")
        } catch (e: Exception) {
            @Assert(e.toString().contains("Exception: String must not be empty"), true)
            returntag = 1
        }
        @Assert(1,returntag)
    }

    @TestCase
    func testElement_33_06(): Unit {
        let cou = "<div 你好=1 data-two=2 id=1><p data-one=3 id=2>Text</div><div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsByAttributeStarting("你好")
        @Assert(sc.toString().contains("<div 你好=\"1\" data-two=\"2\" "),true)
        @Assert(72,sc.toString().size)
    }

    @TestCase
    func testElement_33_07(): Unit {
        let cou = "<div /#￥=1 data-two=2 id=1><p data-one=3 id=2>Text</div><div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsByAttributeStarting("/#￥")
        @Assert(0,sc.toString().size)
    }
}
