// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class ParserTest {
    @TestCase
    func testSelector_09_01(): Unit {
        let dic = "<div Title=Foo /><div Title=Bar /><div Style=Qux /><div title=Balim /><div title=SLIM />" +
            "<div data-name='with spaces'/>"
        let sc = Soup4cj.parse(dic)
        let src = sc.select("[TITLE=foo]")
        @Assert(23,src.toString().size)
        @Assert(sc.toString().contains("<div data-name=\"with spaces\"></div>"),true)
    }

    @TestCase
    func testSelector_09_02(): Unit {
        let dic = "<div Title=Foo /><div Title=Bar /><div Style=Qux /><div title=Balim /><div title=SLIM />" +
            "<div data-name='with spaces'/>"
        let sc = Soup4cj.parse(dic)
        let src = sc.selectFirst("[TITLE=foo]").getOrThrow()
        @Assert(23,src.toString().size)
        @Assert(sc.toString().contains("<div title=\"Bar\"></div>"),true)
    }

    @TestCase
    func testSelector_09_03(): Unit {
        let dic = "<div Title=Foo /><div Title=Bar /><div Style=Qux /><div title=Balim /><div title=SLIM />" +
            "<div data-name='with spaces'/>"
        let sc = Soup4cj.parse(dic)
        let src = sc.select("[title=\"foo\"]")
        @Assert(23,src.toString().size)
        @Assert(sc.toString().contains("<div title=\"SLIM\"></div>"),true)
    }

    @TestCase
    func testSelector_09_04(): Unit {
        let dic = "<div Title=Foo /><div Title=Bar /><div Style=Qux /><div title=Balim /><div title=SLIM />" +
            "<div data-name='with spaces'/>"
        let sc = Soup4cj.parse(dic)
        let src = sc.selectFirst("[title=\"foo\"]").getOrThrow()
        @Assert(23,src.toString().size)
        @Assert(sc.toString().contains("<div style=\"Qux\"></div>"),true)
    }
}
