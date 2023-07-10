// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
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
        } catch (e: Exception) {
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
        } catch (e: Exception) {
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
        } catch (e: Exception) {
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
        } catch (e: Exception) {
            isBool = true
            @Assert(e.message, "Split offset must not be greater than current text length")
        }
        @Assert(isBool, true)
    }
}
