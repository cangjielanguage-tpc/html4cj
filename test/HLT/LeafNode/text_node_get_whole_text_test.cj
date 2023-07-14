// 3rd_party_lib:html4cj/build/html4cj
// 3rd_party_lib_ohos:html4cj/build/aarch64-linux-ohos/html4cj
from html4cj import html4cj.*
from std import unittest.*
from std import collection.*

@Test
public class TextNodeGetWholeTextTest {
    let strAll1: String =
        "TextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNodeTextNode"

    @TestCase
    func textNodeGetWholeText01(): Unit {
        var textNode: TextNode = TextNode("")
        @Assert(textNode.getWholeText(), "")
    }

    @TestCase
    func textNodeGetWholeText02(): Unit {
        var textNode: TextNode = TextNode(" ")
        @Assert(textNode.getWholeText(), " ")
    }

    @TestCase
    func textNodeGetWholeText03(): Unit {
        var textNode: TextNode = TextNode(strAll1)
        @Assert(textNode.getWholeText(), strAll1)
    }

    @TestCase
    func textNodeGetWholeText04(): Unit {
        var textNode: TextNode = TextNode("~!@#$%^&*(){}><asdasadsdadas")
        @Assert(textNode.getWholeText(), "~!@#$%^&*(){}><asdasadsdadas")
    }
}
