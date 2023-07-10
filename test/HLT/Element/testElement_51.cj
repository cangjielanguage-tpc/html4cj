// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*
from std import regex.*

@Test
public class NodeTest {
    @TestCase
    func testElement_51_01(): Unit {
        let cou = "<div><p class='mellow yellow'></p><p class='red green'></p>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("p").first().getOrThrow()
        let sc = str.className()
        @Assert(13,sc.size)
    }

    @TestCase
    func testElement_51_02(): Unit {
        let cou = "<div><span class='mellow yellow'></span><p class='red green'></p>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.className()
        @Assert(0,sc.size)
    }

    @TestCase
    func testElement_51_03(): Unit {
        let cou = "<div><span class='mellow yellow'></span><p class='red green'></p>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("div").first().getOrThrow()
        let sc = str.classNames()
        @Assert(0,sc.size)
    }

    @TestCase
    func testElement_51_04(): Unit {
        let cou = "<div><p class='mellow yellow'></p><p class='red green'></p>"
        var doc = Soup4cj.parse(cou)
        var str = doc.select("p").first().getOrThrow()
        let sc = str.classNames()
        @Assert(2,sc.size)
    }
}
