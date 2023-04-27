// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from soup4cj import soup4cj.*

main(): Int64 {
    var attr: Attribute = Attribute("key", "value &")
    if (attr.html().equals("key=\"value &amp;\"")) {
        println("pass1")
    }
    if (attr.toString().equals(attr.html())) {
        println("pass2")
    }
    if (attr.getKey().equals("key")) {
        println("pass3")
    }
    if (attr.getValue().equals("value &")) {
        println("pass4")
    }
    if (attr.hasDeclaredValue()) {
        println("pass5")
    }

    return 0
}
