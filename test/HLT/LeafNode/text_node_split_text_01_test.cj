// 3rd_party_lib:html4cj/build/html4cj
// 3rd_party_lib_ohos:html4cj/build/aarch64-linux-ohos/html4cj
from html4cj import html4cj.*
from std import unittest.*
from std import collection.*

@Test
public class TextNodeSplitTextTest {
    @TestCase
    func textNodeSplitText01(): Unit {
        var textNode: TextNode = TextNode("")
        var isBool: Bool = false
        try {
            textNode.splitText(-3)
        } catch (e: ValidationException) {
            isBool = true
            @Assert(e.message, "Split offset must be not be negative")
        }
        @Assert(isBool, true)
    }

    @TestCase
    func textNodeSplitText02(): Unit {
        var textNode: TextNode = TextNode("")
        var isBool: Bool = false
        try {
            textNode.splitText(-1)
        } catch (e: ValidationException) {
            isBool = true
            @Assert(e.message, "Split offset must be not be negative")
        }
        @Assert(isBool, true)
    }

    @TestCase
    func textNodeSplitText03(): Unit {
        var textNode: TextNode = TextNode("")
        var isBool: Bool = false
        try {
            textNode.splitText(0)
        } catch (e: ValidationException) {
            isBool = true
            @Assert(e.message, "Split offset must not be greater than current text length")
        }
        @Assert(isBool, true)
    }

    @TestCase
    func textNodeSplitText04(): Unit {
        var textNode: TextNode = TextNode("")
        var isBool: Bool = false
        try {
            textNode.splitText(2)
        } catch (e: ValidationException) {
            isBool = true
            @Assert(e.message, "Split offset must not be greater than current text length")
        }
        @Assert(isBool, true)
    }
}
