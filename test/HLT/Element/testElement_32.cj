// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class NodeTest {
    @TestCase
    func testElement_32_01(): Unit {
        let cou = "<div style='bold'><p title=qux><p><b style></b></p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsByAttribute("style")
        @Assert(sc.toString().contains("bold"),true)
        @Assert(82,sc.toString().size)
    }

    @TestCase
    func testElement_32_02(): Unit {
        let cou = "<div AQE='bold'><p title=qux><p><b style></b></p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.getElementsByAttribute("AQE")
        @Assert(sc.toString().contains("style></b></p>"),true)
        @Assert(66,sc.toString().size)
    }

    @TestCase
    func testElement_32_03(): Unit {
        let cou = "<div AQE='bold'><p 中国心=qux><p><b style></b></p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("p").first().getOrThrow()
        let sc = str.getElementsByAttribute("中国心")
        @Assert(sc.toString().contains("<p 中国心=\"qux\"></p>"),true)
        @Assert(17,sc.toString().size)
    }

    @TestCase
    func testElement_32_04(): Unit {
        let cou = "<div AQE='bold'><p */n=qux><p><b style></b></p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("p").first().getOrThrow()
        let sc = str.getElementsByAttribute("*/n")
        @Assert(0,sc.toString().size)
    }

    @TestCase
    func testElement_32_05(): Unit {
        let cou = "<div AQE='bold'><p */n=qux><p><b style></b></p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("p").first().getOrThrow()
        let sc = str.getElementsByAttribute("sps")
        @Assert(0,sc.toString().size)
    }

    @TestCase
    func testElement_32_06(): Unit {
        let cou = "<div AQE='bold'><p */n=qux><p><b style></b></p></div>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("p").first().getOrThrow()
        var returntag = -1
        try {
            str.getElementsByAttribute("")
        } catch (e: Exception) {
            @Assert(e.toString().contains("Exception: String must not be empty"), true)
            returntag = 1
        }
        @Assert(1,returntag)
    }
}
