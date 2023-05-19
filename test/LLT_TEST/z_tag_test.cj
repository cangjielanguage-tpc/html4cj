package soup4cj

@Test
public class TagTest {
    @TestCase
    public func isCaseSensitive(): Unit {
        let p1: Tag = Tag.valueOf("P")
        let p2: Tag = Tag.valueOf("p")
        @Assert(refEq(p1, p2), false)
    }

    @TestCase
    public func canBeInsensitive(): Unit {
        let script1: Tag = Tag.valueOf("script", ParseSettings.htmlDefault)
        let script2: Tag = Tag.valueOf("SCRIPT", ParseSettings.htmlDefault)
        @Assert(script1== script2)
    }

    @TestCase
    public func trims(): Unit {
        let p1: Tag = Tag.valueOf("p")
        let p2: Tag = Tag.valueOf(" p ")
        @Assert(p1== p2)
    }

    @TestCase
    public func equality(): Unit {
        let p1: Tag = Tag.valueOf("p")
        let p2: Tag = Tag.valueOf("p")
        @Assert(p1== p2)
        @Assert(refEq(p1,p2))
    }

    @TestCase
    public func divSemantics(): Unit {
        let div: Tag = Tag.valueOf("div")

        @Assert(div.isBlock())
        @Assert(div.formatAsBlock())
    }

    @TestCase
    public func pSemantics(): Unit {
        let p: Tag = Tag.valueOf("p")

        @Assert(p.isBlock())
        @Assert(p.formatAsBlock(), false)
    }

    @TestCase
    public func imgSemantics(): Unit {
        let img: Tag = Tag.valueOf("img")
        @Assert(img.isInline())
        @Assert(img.isSelfClosing())
        @Assert(img.isBlock(),false)
    }

    @TestCase
    public func defaultSemantics(): Unit {
        let foo: Tag = Tag.valueOf("FOO") // not defined
        let foo2: Tag = Tag.valueOf("FOO")

        @Assert(foo==foo2)
        @Assert(foo.isInline())
        @Assert(foo.formatAsBlock())
    }

    @TestCase
    public func valueOfChecksNotEmpty(): Unit {
        try {
            Tag.valueOf(" ")
        } catch (e: ValidationException) {
            return
        }
        throw Exception()
    }

    @TestCase
    public func knownTags(): Unit {
        @Assert(Tag.checkKnownTag("div"))
        @Assert(Tag.checkKnownTag("explain"), false)
    }

    @TestCase
    public func initTest(): Unit {
        let foo1: Tag = Tag.valueOf("FOO")
        let foo2: Tag = Tag.valueOf("FOO")
        @Assert(foo1.hashCode(),foo2.hashCode())
        @Assert(false,foo2.isEmpty())
        @Assert(false,foo2.isKnownTag())
        @Assert(false,foo2.preserveWhitespace())
        @Assert(false,foo2.isFormListed())
        @Assert(false,foo2.isFormSubmittable())
        foo2.setSelfClosing()
        @Assert(foo1.hashCode() == foo2.hashCode(), false)
    }
}
