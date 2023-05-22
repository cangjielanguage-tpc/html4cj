package soup4cj

@Test
public class SrcRangeTest {
    @TestCase
    public func initTest(): Unit {
        // 1 
        var srcPosition: SrcPosition = SrcPosition(10, 1, 1)
        var srcPosition1: SrcPosition = SrcPosition(20, 2, 2)
        var srcRange: SrcRange = SrcRange(srcPosition, srcPosition1)
        println(srcRange.hashCode())
        @Assert(srcRange.start(), srcPosition)
        @Assert(srcRange.end(), srcPosition1)
        @Assert(srcRange.isTracked(), true)
        @Assert(srcRange.toString(), "1,1:10-2,2:20")
        @Assert(srcRange != srcRange, false)
        @Assert(srcRange == srcRange, true)
         var attributes: Attributes = Attributes()
        attributes.put("data-id", "1")
        attributes.put("data-class", "html")
        let p1: Tag = Tag.valueOf("P")
        var element: Element = Element(p1, "", attributes)
        SrcRange.of(element, false)
        srcRange.track(element, false)

        println("Pass1")
    }
}

@Test
public class SrcPositionTest {
    @TestCase
    public func initTest(): Unit {
        // 1 
        var srcPosition: SrcPosition = SrcPosition(10, 1, 1)
        var srcPosition1: SrcPosition = SrcPosition(20, 2, 2)
        @Assert(srcPosition != srcPosition1, true)

        println("Pass1")
    }

    @TestCase
    public func posTest(): Unit {
        // 2
        var srcPosition: SrcPosition = SrcPosition(10, 1, 1)
        @Assert(srcPosition.pos(), 10)

        println("Pass2")
    }

    @TestCase
    public func lineNumberTest(): Unit {
        // 3
        var srcPosition: SrcPosition = SrcPosition(10, 1, 1)
        @Assert(srcPosition.lineNumber(),1)

        println("Pass3")
    }

    @TestCase
    public func columnNumberTest(): Unit {
        // 4
        var srcPosition: SrcPosition = SrcPosition(10, 1, 1)
        @Assert(srcPosition.columnNumber(),1)

        println("Pass4")
    }

    @TestCase
    public func isTrackedTest(): Unit {
        // 5
        var srcPosition: SrcPosition = SrcPosition(10, 1, 1)
        @Assert(srcPosition.isTracked(), true)

        println("Pass5")
    }
}
