// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from soup4cj import soup4cj.*

main(): Int64 {
    var s: String = "1"
    var sNone: ?String
    Validate.notNullParam(s, "msg")

    Validate.ensureNotNull(s)
    try {
        Validate.ensureNotNull(None<String>)
        return 1
    } catch (e: ValidationException) {
        println("pass1")
    }

    Validate.ensureNotNull(s, "msg")
    try {
        Validate.ensureNotNull(None<String>, "msg")
        return 1
    } catch (e: ValidationException) {
        println("pass2")
    }

    try {
        Validate.isTrue(false)
        return 1
    } catch (e: ValidationException) {
        println("pass3")
    }

    try {
        Validate.isTrue(false, "msg")
        return 1
    } catch (e: ValidationException) {
        println("pass4")
    }

    try {
        Validate.isFalse(true)
        return 1
    } catch (e: ValidationException) {
        println("pass5")
    }

    try {
        Validate.isFalse(true, "msg")
        return 1
    } catch (e: ValidationException) {
        println("pass6")
    }

    var attribute: Attribute = Attribute("key", "value")

    Validate.noNullElements(attribute)

    Validate.notEmptyParam("test", "msg")
    try {
        Validate.notEmptyParam(None<String>, "msg")
        return 1
    } catch (e: ValidationException) {
        println("pass7")
    }
    try {
        Validate.notEmptyParam("", "msg")
        return 1
    } catch (e: ValidationException) {
        println("pass8")
    }

    Validate.notEmpty("test", "msg")
    try {
        Validate.notEmpty(None<String>, "msg")
        return 1
    } catch (e: ValidationException) {
        println("pass9")
    }
    try {
        Validate.notEmpty("", "msg")
        return 1
    } catch (e: ValidationException) {
        println("pass10")
    }

    try {
        Validate.wtf("test")
        return 1
    } catch (e: Exception) {
        println("pass11")
    }

    try {
        Validate.fail("test")
        return 1
    } catch (e: ValidationException) {
        println("pass12")
    }

    return 0
}
