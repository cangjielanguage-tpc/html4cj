// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class NodeTest {
    @TestCase
    func testElement_03_01(): Unit {
        var tag: Tag = Tag.valueOf("cc")
        var noBase: Element = Element(tag, "")
        let scc = "relHref"
        let scc1 = ##"你好\n"##
        let str = noBase.attr(scc, scc1)
        @Assert(false,noBase!=str)
    }

    @TestCase
    func testElement_03_02(): Unit {
        var tag: Tag = Tag.valueOf("cc")
        var noBase: Element = Element(tag, "")
        let scc = ""
        let scc1 = ##"你好\n"##
        let str = noBase.attr(scc, scc1)
        @Assert(false,noBase!=str)
    }

    @TestCase
    func testElement_03_03(): Unit {
        var tag: Tag = Tag.valueOf("cc")
        var noBase: Element = Element(tag, "")
        let scc = """
                Hello,
                Cangjie Lang
            """
        let scc1 = ##"你好\n"##
        let str = noBase.attr(scc, scc1)
        @Assert(false,noBase!=str)
    }

    @TestCase
    func testElement_03_04(): Unit {
        var tag: Tag = Tag.valueOf("cc")
        var noBase: Element = Element(tag, "")
        let scc = "$%#$@$$"
        let scc1 = ""
        let str = noBase.attr(scc, scc1)
        @Assert(false,noBase!=str)
    }
}
