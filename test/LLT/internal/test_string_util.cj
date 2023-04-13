// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from soup4cj import soup4cj.*
from std import collection.ArrayList

main(): Int64 {
    if (join() != 0) {
        return 1
    }
    if (padding() != 0) {
        return 1
    }
    if (paddingInACan() != 0) {
        return 1
    }
    if (isBlank() != 0) {
        return 1
    }
    if (isNumeric() != 0) {
        return 1
    }
    if (isWhitespace() != 0) {
        return 1
    }
    if (normaliseWhiteSpace() != 0) {
        return 1
    }
    if (normaliseWhiteSpaceHandlesHighSurrogates() != 0) {
        return 1
    }
    if (resolvesRelativeUrls() != 0) {
        return 1
    }
    if (stripsControlCharsFromUrls() != 0) {
        return 1
    }
    if (allowsSpaceInUrl() != 0) {
        return 1
    }
    if (isAscii() != 0) {
        return 1
    }

    return 0
}

func join(): Int64 {
    // 1
    if (!StringUtil.join(ArrayList<String>([""]), " ").equals("")) {
        return 1
    }
    if (!StringUtil.join(ArrayList<String>(["one"]), " ").equals("one")) {
        return 1
    }
    if (!StringUtil.join(ArrayList<String>(["one", "two", "three"]), " ").equals("one two three")) {
        return 1
    }
    println("Pass1")

    return 0
}

func padding(): Int64 {
    // 2
    if (!StringUtil.padding(0).equals("")) {
        return 1
    }
    if (!StringUtil.padding(1).equals(" ")) {
        return 1
    }
    if (!StringUtil.padding(2).equals("  ")) {
        return 1
    }
    if (!StringUtil.padding(15).equals("               ")) {
        return 1
    }
    if (!StringUtil.padding(45).equals("                              ")) {
        // we default to tap out at 30
        return 1
    }

    // memoization is up to 21 blocks (0 to 20 spaces) and exits early before min checks making maxPaddingWidth unused
    if (!StringUtil.padding(0, -1).equals("")) {
        return 1
    }
    if (!StringUtil.padding(20, -1).equals("                    ")) {
        return 1
    }

    // this test escapes memoization and continues through
    if (!StringUtil.padding(21, -1).equals("                     ")) {
        return 1
    }

    // this test escapes memoization and using unlimited length (-1) will allow requested spaces
    if (!StringUtil.padding(30, -1).equals("                              ")) {
        return 1
    }
    if (!StringUtil.padding(45, -1).equals("                                             ")) {
        return 1
    }

    // we tap out at 0 for this test
    if (!StringUtil.padding(0, 0).equals("")) {
        return 1
    }

    // as memoization is escaped, setting zero for max padding will not allow any requested width
    if (!StringUtil.padding(21, 0).equals("")) {
        return 1
    }

    // we tap out at 30 for these tests making > 30 use 30
    if (!StringUtil.padding(0, 30).equals("")) {
        return 1
    }
    if (!StringUtil.padding(1, 30).equals(" ")) {
        return 1
    }
    if (!StringUtil.padding(2, 30).equals("  ")) {
        return 1
    }
    if (!StringUtil.padding(15, 30).equals("               ")) {
        return 1
    }
    if (!StringUtil.padding(45, 30).equals("                              ")) {
        return 1
    }

    // max applies regardless of memoized
    if (StringUtil.padding(20, 5).size != 5) {
        return 1
    }
    println("Pass2")

    return 0
}

func paddingInACan(): Int64 {
    // 3
    var padding3: Array<String> = StringUtil.paddingList
    if (padding3.size != 21) {
        return 1
    }
    for (i in 0..padding3.size) {
        if (padding3[i].size != i) {
            return 1
        }
    }
    println("Pass3")

    return 0
}

func isBlank(): Int64 {
    // 4
    if (!StringUtil.isBlank("")) {
        return 1
    }
    if (!StringUtil.isBlank("      ")) {
        return 1
    }
    if (!StringUtil.isBlank("   \r\n  ")) {
        return 1
    }
    if (StringUtil.isBlank("hello")) {
        return 1
    }
    if (StringUtil.isBlank("   hello   ")) {
        return 1
    }
    println("Pass4")

    return 0
}

func isNumeric(): Int64 {
    // 5
    if (StringUtil.isNumeric("")) {
        return 1
    }
    if (StringUtil.isNumeric(" ")) {
        return 1
    }
    if (StringUtil.isNumeric("123 546")) {
        return 1
    }
    if (StringUtil.isNumeric("hello")) {
        return 1
    }
    if (StringUtil.isNumeric("123.334")) {
        return 1
    }
    if (!StringUtil.isNumeric("1")) {
        return 1
    }
    if (!StringUtil.isNumeric("1234")) {
        return 1
    }
    println("Pass5")

    return 0
}

func isWhitespace(): Int64 {
    // 6
    if (!StringUtil.isWhitespace(' ')) {
        return 1
    }
    if (!StringUtil.isWhitespace('\t')) {
        return 1
    }
    if (!StringUtil.isWhitespace('\n')) {
        return 1
    }
    if (!StringUtil.isWhitespace('\r')) {
        return 1
    }
    if (!StringUtil.isWhitespace('\f')) {
        return 1
    }
    if (StringUtil.isWhitespace('\u{a0}')) {
        return 1
    }
    if (StringUtil.isWhitespace('\u{2000}')) {
        return 1
    }
    if (StringUtil.isWhitespace('\u{3000}')) {
        return 1
    }
    println("Pass6")

    return 0
}

func normaliseWhiteSpace(): Int64 {
    // 7
    if (!StringUtil.normaliseWhitespace("    \r \n \r\n").equals(" ")) {
        return 1
    }
    if (!StringUtil.normaliseWhitespace("   hello   \r \n  there    \n").equals(" hello there ")) {
        return 1
    }
    if (!StringUtil.normaliseWhitespace("hello").equals("hello")) {
        return 1
    }
    if (!StringUtil.normaliseWhitespace("hello\nthere").equals("hello there")) {
        return 1
    }
    println("Pass7")

    return 0
}

func normaliseWhiteSpaceHandlesHighSurrogates(): Int64 {
    // 8
    var test71540chars: String = "\u{2a6b2}\u{304b}\u{309a}  1"
    var test71540charsExpectedSingleWhitespace: String = "\u{2a6b2}\u{304b}\u{309a} 1"
    if (!test71540charsExpectedSingleWhitespace.equals(StringUtil.normaliseWhitespace(test71540chars))) {
        return 1
    }

    // TODO
    println("Pass8")

    return 0
}

func resolvesRelativeUrls(): Int64 {
    // 9
    // TODO
    println("Pass9")

    return 0
}

func stripsControlCharsFromUrls(): Int64 {
    // 10
    // TODO
    println("Pass10")

    return 0
}

func allowsSpaceInUrl(): Int64 {
    // 11
    // TODO
    println("Pass11")

    return 0
}

func isAscii(): Int64 {
    // 12
    if (!StringUtil.isAscii("")) {
        return 1
    }
    if (!StringUtil.isAscii("example.com")) {
        return 1
    }
    if (!StringUtil.isAscii("One Two")) {
        return 1
    }
    if (StringUtil.isAscii("🧔")) {
        return 1
    }
    if (StringUtil.isAscii("测试")) {
        return 1
    }
    if (StringUtil.isAscii("测试.com")) {
        return 1
    }
    println("Pass12")

    return 0
}
