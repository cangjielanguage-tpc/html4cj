// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class ParserTest {
    @TestCase
    func testSelector_10_01(): Unit {
        let dic = "<div Title=Foo /><div Title=Bar /><div Style=Qux /><div title=Balim /><div title=SLIM />" +
            "<div data-name='with spaces'/>"
        let sc = Soup4cj.parse(dic)
        let src = sc.select("[data-name=\"with spaces\"]")
        @Assert(35,src.toString().size)
        @Assert(sc.toString().contains("<div title=\"Balim\"></div>"),true)
    }

    @TestCase
    func testSelector_10_02(): Unit {
        let dic = "<div Title=Foo /><div Title=Bar /><div Style=Qux /><div title=Balim /><div title=SLIM />" +
            "<div data-name='with spaces'/>"
        let sc = Soup4cj.parse(dic)
        let src = sc.selectFirst("[data-name=\"with spaces\"]").getOrThrow()
        @Assert(35,src.toString().size)
        @Assert(sc.toString().contains("<div title=\"Bar\"></div>"),true)
    }

    @TestCase
    func testSelector_10_03(): Unit {
        let dic = "<div Title=Foo /><div Title=Bar /><div Style=Qux /><div title=Balim /><div title=SLIM />" +
            "<div data-name='with spaces'/>"
        let sc = Soup4cj.parse(dic)
        let src = sc.select("[title=\"Foo\"]")
        @Assert(23,src.toString().size)
        @Assert(sc.toString().contains("<div title=\"Foo\"></div>"),true)
    }

    @TestCase
    func testSelector_10_04(): Unit {
        let dic = "<div Title=Foo /><div Title=Bar /><div Style=Qux /><div title=Balim /><div title=SLIM />" +
            "<div data-name='with spaces'/>"
        let sc = Soup4cj.parse(dic)
        let src = sc.selectFirst("[title=\"Foo\"]").getOrThrow()
        @Assert(23,src.toString().size)
        @Assert(sc.toString().contains("<div title=\"Foo\"></div>"),true)
    }
}
