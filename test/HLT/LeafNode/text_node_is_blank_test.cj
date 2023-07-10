// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class TextNodeIsBlankTest {
    let strAll1: String =
        "TextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNode"

    @TestCase
    func textNodeIsBlank01(): Unit {
        var textNode: TextNode = TextNode("")
        @Assert(textNode.isBlank(), true)
    }

    @TestCase
    func textNodeIsBlank02(): Unit {
        var textNode: TextNode = TextNode(" ")
        @Assert(textNode.isBlank(), true)
    }

    @TestCase
    func textNodeIsBlank03(): Unit {
        var textNode: TextNode = TextNode(strAll1)
        @Assert(textNode.isBlank(), false)
    }

    @TestCase
    func textNodeIsBlank04(): Unit {
        var textNode: TextNode = TextNode("~!@#$%^&*(){}><asdasadsdadas")
        @Assert(textNode.isBlank(), false)
    }

    @TestCase
    func textNodeIsBlank05(): Unit {
        var textNode: TextNode = TextNode("\n")
        @Assert(textNode.isBlank(), true)
    }
}
