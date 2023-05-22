package soup4cj

@Test
public class ElementTest {
    @TestCase
    public func initTest(): Unit {
        // 1
        let p1: Tag = Tag.valueOf("P")
        var element1: Element = Element(p1, "")
        @Assert(element1.hasChildNodes(), false)

        println("Pass1")
    }

    @TestCase
    public func ensureChildNodesTest(): Unit {
        // 2
        var element: Element = Element("html")
        var list: ArrayList<Node> = element.ensureChildNodes()
        @Assert(list.size, 0)

        println("Pass2")
    }

    @TestCase
    public func hasAttributesTest(): Unit {
        // 3
        var element: Element = Element("html")
        @Assert(element.hasAttributes(), true)

        println("Pass3")
    }

    @TestCase
    public func attributesTest(): Unit {
        // 4
        var attributes: Attributes = Attributes()
        attributes.put("id", "1")
        attributes.put("class", "html")
        let p1: Tag = Tag.valueOf("P")
        var element: Element = Element(p1, "", attributes)
        @Assert(element.attributes(), attributes)

        println("Pass4")
    }

    @TestCase
    public func baseUriTest(): Unit {
        // 5
        var attributes: Attributes = Attributes()
        attributes.put("id", "1")
        attributes.put("class", "html")
        let p1: Tag = Tag.valueOf("P")
        var element: Element = Element(p1, "", attributes)
        @Assert(element.baseUri(), "")
        element.doSetBaseUri("https://www.baidu.com/")
        @Assert(element.baseUri(), "https://www.baidu.com/")

        println("Pass5")
    }

    @TestCase
    public func childNodeSizeTest(): Unit {
        // 6
        var attributes: Attributes = Attributes()
        attributes.put("id", "1")
        attributes.put("class", "html")
        let p1: Tag = Tag.valueOf("P")
        var element: Element = Element(p1, "", attributes)
        @Assert(element.childNodeSize(), 0)

        println("Pass6")
    }

    @TestCase
    public func nodeNameTest(): Unit {
        // 7
        var attributes: Attributes = Attributes()
        attributes.put("id", "1")
        attributes.put("class", "html")
        let p1: Tag = Tag.valueOf("P")
        var element: Element = Element(p1, "", attributes)
        @Assert(element.nodeName(), "P")

        println("Pass7")
    }

    @TestCase
    public func tagTest(): Unit {
        // 8
        var attributes: Attributes = Attributes()
        attributes.put("id", "1")
        attributes.put("class", "html")
        let p1: Tag = Tag.valueOf("P")
        var element: Element = Element(p1, "", attributes)
        @Assert(element.tag(), p1)
        @Assert(element.tagName(), "P")

        println("Pass8")
    }

    @TestCase
    public func isBlockTest(): Unit {
        // 8
        var attributes: Attributes = Attributes()
        attributes.put("id", "1")
        attributes.put("class", "html")
        let p1: Tag = Tag.valueOf("P")
        var element: Element = Element(p1, "", attributes)
        @Assert(element.isBlock(), true)

        println("Pass8")
    }

    @TestCase
    public func idTest(): Unit {
        // 8
        var attributes: Attributes = Attributes()
        attributes.put("id", "1")
        attributes.put("class", "html")
        let p1: Tag = Tag.valueOf("P")
        var element: Element = Element(p1, "", attributes)
        @Assert(element.id(), "1")

        println("Pass8")
    }

    @TestCase
    public func idSetTest(): Unit {
        // 8
        var attributes: Attributes = Attributes()
        attributes.put("id", "1")
        attributes.put("class", "html")
        let p1: Tag = Tag.valueOf("P")
        var element: Element = Element(p1, "", attributes)
        @Assert(element.id(), "1")
        element.id("2")
        @Assert(element.id(), "2")

        println("Pass8")
    }

    @TestCase
    public func attrTest(): Unit {
        // 8
        var attributes: Attributes = Attributes()
        attributes.put("id", "1")
        attributes.put("class", "html")
        let p1: Tag = Tag.valueOf("P")
        var element: Element = Element(p1, "", attributes)
        @Assert(element.attributes().size,3)
        element.attr("class", false)
        @Assert(element.attributes().size,2)
        element.removeAttr("id")
        @Assert(element.attributes().size,1)
        element.clearAttributes()
        @Assert(element.attributes().size,0)

        println("Pass8")
    }

    @TestCase
    public func datasetTest(): Unit {
        // 8
        var attributes: Attributes = Attributes()
        attributes.put("data-id", "1")
        attributes.put("data-class", "html")
        let p1: Tag = Tag.valueOf("P")
        var element: Element = Element(p1, "", attributes)
        var data: Iterator<(String, ?String)> = element.dataset()
        @Assert(data.next().getOrThrow()[0],"data-id")
        @Assert(data.next().getOrThrow()[0],"data-class")

        println("Pass8")
    }

    @TestCase
    public func parentElementTest(): Unit {
        // 8
        var attributes: Attributes = Attributes()
        attributes.put("data-id", "1")
        attributes.put("data-class", "html")
        let p1: Tag = Tag.valueOf("P")
        var element: Element = Element(p1, "", attributes)
        @Assert(element.parentElement(), None)
        @Assert(element.childrenSize(), 0)

        println("Pass8")
    }

    @TestCase
    public func children1Test(): Unit {
        // 8
        var element1: Element = Element("html")
        var element2: Element = Element("body")
        var element3: Element = Element("p")
        element2.appendChild(element3)
        element1.appendChild(element2)
        @Assert(element3.root() == element1, true)
        @Assert(element3.root() != element2, true)
        @Assert(element1.childrenSize(), 1)

        println("Pass8")
    }

    @TestCase
    public func children2Test(): Unit {
        // 8
        var element1: Element = Element("html")
        var element2: Element = Element("body")
        var element3: Element = Element("p")
        element2.prependChild(element3)
        element1.prependChild(element2)
        @Assert(element3.root() == element1, true)
        @Assert(element3.root() != element2, true)
        @Assert(element1.childrenSize(), 1)
        @Assert(element1.child(0) == element2, true)
        element1.empty()
        @Assert(element1.childrenSize(), 0)

        println("Pass8")
    }

    @TestCase
    public func children3Test(): Unit {
        // 8
        var element1: Element = Element("html")
        var element2: Element = Element("body")
        var element3: Element = Element("p")
        var element4: Element = Element("p1")
        var element5: Element = Element("p2")
        var list: Array<Node> = [element3, element4, element5]
        element2.appendChildren(list)
        element1.appendChild(element2)
        @Assert(element3.root() == element1, true)
        @Assert(element3.root() != element2, true)
        @Assert(element1.childrenSize(), 1)
        @Assert(element2.childrenSize(), 3)
        @Assert(element1.child(0) == element2, true)
        element1.empty()
        @Assert(element1.childrenSize(), 0)

        println("Pass8")
    }

    @TestCase
    public func children4Test(): Unit {
        // 8
        var element1: Element = Element("html")
        var element2: Element = Element("body")
        var element3: Element = Element("p")
        var element4: Element = Element("p1")
        var element5: Element = Element("p2")
        var list: Array<Node> = [element3, element4, element5]
        element2.prependChildren(list)
        element1.prependChild(element2)
        @Assert(element3.root() == element1, true)
        @Assert(element3.root() != element2, true)
        @Assert(element1.childrenSize(), 1)
        @Assert(element2.childrenSize(), 3)
        @Assert(element1.child(0) == element2, true)
        element1.empty()
        @Assert(element1.childrenSize(), 0)
        element3.appendTo(element1)
        @Assert(element1.childrenSize(), 1)
        element1.insertChildren(0, element4, element5)
        @Assert(element1.childrenSize(), 3)

        println("Pass8")
    }

    @TestCase
    public func children5Test(): Unit {
        var element1: Element = Element("body")
        var element2: Element = Element("p0")
        var element3: Element = Element("p1")
        var element4: Element = Element("p2")
        var element5: Element = Element("p3")
        var element6: Element = Element("p4")
        element1.appendChild(element2)
        element1.appendChild(element3)
        element1.prependChild(element4)
        println(element2.hasParent())
        @Assert(element1.childrenSize(), 3)
        element2.before(element5)
        element2.after(element6)
        @Assert(element1.childrenSize(), 5)

        println("Pass8")
    }
}
