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
    // TODO
    println("Pass1")

    return 0
}

func padding(): Int64 {
    // 2
    // TODO
    println("Pass2")

    return 0
}

func paddingInACan(): Int64 {
    // 3
    // TODO
    println("Pass3")

    return 0
}

func isBlank(): Int64 {
    // 4
    // TODO
    println("Pass4")

    return 0
}

func isNumeric(): Int64 {
    // 5
    // TODO
    println("Pass5")

    return 0
}

func isWhitespace(): Int64 {
    // 6
    // TODO
    println("Pass6")

    return 0
}

func normaliseWhiteSpace(): Int64 {
    // 7
    // TODO
    println("Pass7")

    return 0
}

func normaliseWhiteSpaceHandlesHighSurrogates(): Int64 {
    // 8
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
    // TODO
    println("Pass12")

    return 0
}
