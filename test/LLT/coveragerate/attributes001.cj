// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from soup4cj import soup4cj.*

main(): Int64 {
    var attributes: Attributes = Attributes()
    attributes.put("key1", "value1")
    attributes.put("key2", "value2")
    attributes.put("key3", "value3")
    var attributes2: Attributes = Attributes()
    attributes2.put("key1", "value1")
    attributes2.put("key2", "value2")
    attributes2.put("key3", "value3")
    attributes.hashCode()
    if (!attributes.equals(attributes2)) {
        return 1
    }
    if (attributes.equals(None)) {
        return 1
    }
    if (attributes == Attributes()) {
        return 1
    }
    if (attributes != attributes2) {
        return 1
    }
    attributes.removeIgnoreCase("key1")
    attributes.addAll(attributes2)
    attributes.removeIgnoreCase("Key2")
    attributes.addAll(Attributes())
    attributes.put("key1", true)
    attributes.put("key3", false)
    if (attributes.isEmpty()) {
        return 1
    }
    attributes.dataIterator()
    attributes.putData("key1", "value1")
    attributes.putData("key2", "value2")
    attributes.getData("key1")
    attributes.getData("")
    attributes.getData("key3")
    attributes.removeData("key2")
    if (attributes.dataSize != 1) {
        return 1
    }

    return 0
}
