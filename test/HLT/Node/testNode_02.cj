// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class NodeTest {
    @TestCase
    func testNode_02_01(): Unit {
        var doc = Soup4cj.parse("<a href=/foo>Hello</a>", "https://jsoup.org/")
        var a = doc.select("a").first().getOrThrow()
        let str = a.attr("href")
        @Assert(str,"/foo")
    }

    @TestCase
    func testNode_02_02(): Unit {
        var doc = Soup4cj.parse("<a href=/foo>Hello</a>", "https://jsoup.org/")
        var a = doc.select("a").first().getOrThrow()
        let str = a.attr("HREF")
        @Assert(str,"/foo")
    }

    @TestCase
    func testNode_02_03(): Unit {
        var doc = Soup4cj.parse("<a href=/foo>Hello</a>", "https://jsoup.org/")
        var a = doc.select("a").first().getOrThrow()
        let str = a.attr("os")
        @Assert(str,"")
    }

    @TestCase
    func testNode_02_04(): Unit {
        var doc = Soup4cj.parse("<a href=/foo>Hello</a>", "https://jsoup.org/")
        var a = doc.select("a").first().getOrThrow()
        let str = a.attr("")
        @Assert(str,"")
    }

    @TestCase
    func testNode_02_05(): Unit {
        var doc = Soup4cj.parse("<a href=/foo>Hello</a>", "https://jsoup.org/")
        var a = doc.select("a").first().getOrThrow()
        let str = a.attr("abc:os")
        @Assert(str,"")
    }

    @TestCase
    func testNode_02_06(): Unit {
        var doc = Soup4cj.parse("<a href=/foo>Hello</a>", "https://jsoup.org/")
        var a = doc.select("a").first().getOrThrow()
        let str = a.attr("中文值【哈喽！】/")
        @Assert(str,"")
    }
}
