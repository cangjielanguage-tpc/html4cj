// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from soup4cj import soup4cj.*

main(): Int64 {
    var attribute: Attribute = Attribute("key", "value")
    var attribute2: Attribute = Attribute("key", "value")
    attribute.hashCode()
    attribute.clone()
    if (!attribute.getKey().equals("key")) {
        return 1
    }
    if (!attribute.equals(Attribute("key", "value"))) {
        return 1
    }
    if (attribute.equals(None)) {
        return 1
    }
    if (attribute != attribute2) {
        return 1
    }
    if (attribute != Attribute("key", "value")) {
        return 1
    }
    if (attribute == Attribute("key1", "value")) {
        return 1
    }
    if (attribute == Attribute("key", "value1")) {
        return 1
    }
    if (attribute != attribute) {
        return 1
    }

    return 0
}
