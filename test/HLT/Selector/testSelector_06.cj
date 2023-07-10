// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class ParserTest {
    @TestCase
    func testSelector_06_01(): Unit {
        let dic =
            "<p>Excl</p><div class=headline><p>Hello</p><p>There</p></div><div class=headline><h1>Headline</h1></div>"
        let sc = Soup4cj.parse(dic)
        let src = sc.select(".headline")
        @Assert(106,src.toString().size)
        @Assert(sc.toString().contains("<div class=\"headline\">"),true)
    }

    @TestCase
    func testSelector_06_02(): Unit {
        let dic =
            "<p>Excl</p><div class=headline><p>Hello</p><p>There</p></div><div class=headline><h1>Headline</h1></div>"
        let sc = Soup4cj.parse(dic)
        let src = sc.selectFirst(".headline").getOrThrow()
        @Assert(57,src.toString().size)
        @Assert(sc.toString().contains("<p>Excl</p>"),true)
    }

    @TestCase
    func testSelector_06_03(): Unit {
        let dic = "<div><abc:def id=1>Hello</abc:def></div> <abc:def class=bold id=2>There</abc:def>"
        let sc = Soup4cj.parse(dic)
        let src = sc.select(".bold")
        @Assert(47,src.toString().size)
        @Assert(sc.toString().contains("There"),true)
    }

    @TestCase
    func testSelector_06_04(): Unit {
        let dic = "<div><abc:def id=1>Hello</abc:def></div> <abc:def class=bold id=2>There</abc:def>"
        let sc = Soup4cj.parse(dic)
        let src = sc.selectFirst(".bold").getOrThrow()
        @Assert(47,src.toString().size)
        @Assert(sc.toString().contains("</div><abc:def class=\"bold\" id=\"2\">"),true)
    }
}
