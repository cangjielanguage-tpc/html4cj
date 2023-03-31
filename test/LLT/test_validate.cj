// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from soup4cj import soup4cj.*

main(): Int64 {
    if (testValidate1() != 0) {
        return 1
    }
    if (testValidate2() != 0) {
        return 1
    }
    if (testValidate3() != 0) {
        return 1
    }

    return 0
}

func testValidate1(): Int64 {
    // not null
    Validate.notNull("foo")
    var threw: Bool = false
    try {
        Validate.notNull(Option<Any>.None)
        return 1
    } catch (e: Exception) {
        threw = true
    }
    println("Pass1")

    return 0
}

func testValidate2(): Int64 {
    // message
    var threw1: Bool = false
    try {
        Validate.notNull(Option<Any>.None)
        return 1
    } catch (e: ValidationException) {
        threw1 = true
        if (!e.message.equals("Object must not be null")) {
            return 1
        }
    }
    println("Pass2")

    return 0
}

func testValidate3(): Int64 {
    // null param
    var threwBool: Bool = true
    try {
        Validate.notNullParam(Option<Any>.None, "foo")
        return 1
    } catch (e: ValidationException) {
        if (!e.message.equals("The parameter 'foo' must not be null.")) {
            return 1
        }
    }
    println("Pass3")

    return 0
}
