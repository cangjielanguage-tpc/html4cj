// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class NodeTest {
    @TestCase
    func testElement_31_01(): Unit {
        let cou =
            "<div class='mellow yellow'><span class=mellow>Hello <b class='yellow'>Yellow!</b></span><p>Empty</p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsByClass("mellow")
        @Assert(sc.toString().contains("<span class="),true)
        @Assert(177,sc.toString().size)
    }

    @TestCase
    func testElement_31_02(): Unit {
        let cou =
            "<div class='mellow yellow'><span class=MAXES>Hello <b class='yellow'>Yellow!</b></span><p>Empty</p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("span").first().getOrThrow()
        let sc = str.getElementsByClass("MAXES")
        @Assert(sc.toString().contains("Hello"),true)
        @Assert(62,sc.toString().size)
    }

    @TestCase
    func testElement_31_03(): Unit {
        let cou =
            "<div class='mellow yellow'><span class=你好>Hello <b class='yellow'>Yellow!</b></span><p>Empty</p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("span").first().getOrThrow()
        let sc = str.getElementsByClass("你好")
        @Assert(sc.toString().contains("<span class=\"你好\">Hello "),true)
        @Assert(59,sc.toString().size)
    }

    @TestCase
    func testElement_31_04(): Unit {
        let cou =
            "<div class='mellow yellow'><span class=see>Hello <b class='yellow'>Yellow!</b></span><p>Empty</p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("span").first().getOrThrow()
        var returntag = -1
        try {
            str.getElementsByClass("")
        } catch (e: Exception) {
            @Assert(e.toString().contains("Exception: String must not be empty"), true)
            returntag = 1
        }
        @Assert(1,returntag)
    }

    @TestCase
    func testElement_31_05(): Unit {
        let cou =
            "<div class='mellow yellow'><span class=@#>Hello <b class='yellow'>Yellow!</b></span><p>Empty</p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("span").first().getOrThrow()
        let sc = str.getElementsByClass("@#")
        @Assert(sc.toString().contains("<span class=\"@#\">Hello <b class=\"yellow\""),true)
        @Assert(59,sc.toString().size)
    }
}
