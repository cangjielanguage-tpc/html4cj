# soup4cj

## HTML文档结构节点 - 节点属性

### 介绍

### 主要接口

#### class Attribute

```cangjie
/*
 * 单个键+值属性。
 */
public class Attribute <: Hashable & Equatable<Attribute> & ToString {
    /*
     * 根据未编码的（原始）键和值创建一个新属性
     *
     * @参数 key 属性键
     * @参数 value 属性值（可以为None）
     */
    public init(key: String, value: ?String)

    /*
     * 根据未编码的（原始）键和值创建一个新属性
     *
     * @参数 key 属性键
     * @参数 value 属性值（可以为None）
     * @参数 parent 属性列表（可以为None）
     */
    public init(key: String, val: ?String, parent: ?Attributes)

    /*
     * 获取属性密钥
     *
     * @返回值 属性键
     */
    public func getKey(): String

    /*
     * 获取属性值。如果未设置值，将返回一个空字符串。
     *
     * @返回值 属性值
     */
    public func getValue(): String

    /*
     * 设置属性键
     *
     * @参数 key 新密钥；不得为None
     */
    public func setKey(key: String): Unit

    /*
     * 设置新的属性值。
     *
     * @参数 val 新的属性值；可以为None（设置启用的布尔属性）
     * @返回值 旧的属性值，如果旧属性值为None返回为空字符串。
     */
    public func setValue(val: ?String): String

    /*
     * 检查此属性是否有值。
     *
     * @返回值 此属性有值为true,此属性没有值为false
     */
    public func hasDeclaredValue(): Bool

    /*
     * 检查此属性名称是否在HTML5中定义为布尔属性
     *
     * @参数 key 属性键
     * @返回值 是定义过的属性为true，不是定义过的属性为false
     */
    public static func isBooleanAttribute(key: String): Bool

    /*
     * 获取此属性的HTML表示形式
     *
     * @返回值 HTML
     */
    public func html(): String

    /*
     * toString方法，和html()方法相同
     *
     * @返回值 HTML
     */
    public override func toString(): String

    /*
     * 克隆当前对象，返回新的对象
     *
     * @返回值 新的对象
     */
    public func clone(): Attribute

    /*
     * hash值
     *
     * @返回值 对象的hash值
     */
    @overflowWrapping
    public override func hashCode(): Int64

    /*
     * 对比入参对象和当前对象是否不相等
     *
     * @参数 o 入参对象
     * @返回值 不相等为true，相等为false
     */
    public operator func !=(that: Attribute): Bool

    /*
     * 对比入参对象和当前对象是否相等
     *
     * @参数 o 入参对象
     * @返回值 相等为true，不相等为false
     */
    public operator func ==(that: Attribute): Bool
}
```

#### class Attributes

```cangjie
/*
 * 元素的属性。
 */
public class Attributes <: Iterable<Attribute> & Hashable & Equatable<Attributes> & ToString {
    /*
     * 此集合中的属性数
     *
     * @返回值 集合中的属性数
     */
    public prop let size: Int64

    /*
     * 此集合中的前缀为"data-"的属性数
     *
     * @返回值 集合中的前缀为"data-"的属性数
     */
    public prop let dataSize: Int64

    /*
     * 通过属性键获取属性键值
     *
     * @参数 key （区分大小写）属性键
     * @返回值 属性值；如果未设置，则为空字符串。
     */
    public func get(key: String): String

    /*
     * 通过不区分大小写的属性键获取属性值
     *
     * @参数 key （不区分大小写）属性键
     * @返回值 属性值；如果未设置，则为空字符串。
     */
    public func getIgnoreCase(key: String): String

    /*
    * 获得"data-"开头的值
    *
    * @参数 key 要搜索的key（不包含"data-"前缀）
    * @返回值 对应的值（可能为None）
    */
    public func getData(key: String): ?String

    /*
     * 添加新属性。如果属性键已经存在，将产生重复项。
     *
     * @参数 key 区分大小写的属性键（不为None）
     * @参数 value 属性值（可以为None）
     * @返回值 当前属性
     */
    public func add(key: String, value: ?String): Attributes

    /*
     * 添加新属性。如果属性键已经存在，将会替换属性值。
     *
     * @参数 key 区分大小写的属性键（不为None）
     * @参数 value 属性值（可以为None）
     * @返回值 当前属性
     */
    public func put(key: String, value: ?String): Attributes
    
    /*
     * 如果value为false，删除这条属性。如果value为true，并且没有这条属性，添加这条属性，这条属性的值为None，否则覆盖这条属性，值为None。
     *
     * @参数 key 区分大小写的属性键（不为None）
     * @参数 value 布尔值
     * @返回值 当前属性
     */
    public func put(key: String, value: Bool): Attributes

    /*
     * 添加新属性。如果属性键已经存在，将会替换属性值。
     *
     * @参数 attribute 单个属性
     * @返回值 当前属性
     */
    public func put(attribute: Attribute): Attributes
    
    /*
     * 将传入集合中的所有属性添加到此集合中
     *
     * @参数 incoming 传入集合
     */
    public func addAll(incoming: Attributes): Unit

    /*
    * 插入"data-"开头的值
    *
    * @参数 key 要插入的key（不包含"data-"前缀）
    * @参数 value 要插入的value（可能为None）
    * @返回值 如果之前有对应的key则返回的是之前key对应的value值，否则为None
    */
    public func putData(key: String, value: ?String): ?String

    /*
     * 按属性键移除属性。
     *
     * @参数 要删除的属性键
     */
    public func remove(key: String): Unit
    
    /*
     * 按属性键移除属性。(不区分大小写)
     *
     * @参数 要删除的属性键
     */
    public func removeIgnoreCase(key: String): Unit

    /*
    * 删除"data-"开头的值
    *
    * @参数 key 要删除的key（不包含"data-"前缀）
    */
    public func removeData(key: String): Unit

    /*
     * 检查属性键是否存在（区分大小写）
     *
     * @参数 key 要检查属性键（区分大小写）
     * @返回值 如果属性键存在，则为true，否则为false
     */
    public func hasKey(key: String): Bool

    /*
     * 检查属性键是否存在（不区分大小写）
     *
     * @参数 key 要检查属性键（不区分大小写）
     * @返回值 如果属性键存在，则为true，否则为false
     */
    public func hasKeyIgnoreCase(key: String): Bool

    /*
     * 检查属性键是否存在（区分大小写），并且属性值不能为None
     *
     * @参数 key 要检查的密钥
     * @返回值 如果密钥存在，则为true，否则为false
     */
    public func hasDeclaredValueForKey(key: String): Bool

    /*
     * 检查属性键是否存在（不区分大小写），并且属性值不能为None
     *
     * @参数 key 要检查的密钥
     * @返回值 如果密钥存在，则为true，否则为false
     */
    public func hasDeclaredValueForKeyIgnoreCase(key: String): Bool

    /*
     * 判断当前对象是否为空
     *
     * @返回值 是否为空
     */
    public func isEmpty(): Bool
    
    /*
    * 返回当前对象的迭代器
    *
    * @返回值 前对象的迭代器
    */
    public override func iterator(): Iterator<Attribute> 

    /*
     * 将属性作为列表获取，以便进行迭代。
     *
     * @返回值 属性列表
     */
    public func asList(): ArrayList<Attribute>

    /*
     * 检索作为HTML5自定义数据属性的属性的筛选视图
     *
     * @返回值 自定义数据属性的映射。
     */
    public func dataset(): Iterator<(String, ?String)>

    /*
     * 获取这些属性的HTML表示形式。
     *
     * @返回值 HTML
     */
    public func html(): String

    /*
     * toString方法，和html()方法相同
     *
     * @返回值 HTML
     */
    public override func toString(): String

    /*
     * 克隆当前对象，返回新的对象
     *
     * @返回值 新的对象
     */
    public func clone(): Attributes

    /*
    * 在键上加一个反斜杠
    *
    * @参数 key 要添加的密钥
    * @返回值 添加后返回值
    */
    public static func internalKey(key: String): String

    /*
     * hash值
     *
     * @返回值 对象的hash值
     */
    @overflowWrapping
    public override func hashCode(): Int64

    /*
     * 对比入参对象和当前对象是否不相等
     *
     * @参数 o 入参对象
     * @返回值 不相等为true，相等为false
     */
    public operator func !=(that: Attributes): Bool

    /*
     * 对比入参对象和当前对象是否相等
     *
     * @参数 o 入参对象
     * @返回值 相等为true，不相等为false
     */
    public operator func ==(that: Attributes): Bool
}
```

### 示例

#### class Attribute


```cangjie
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
    var attr1: Attribute = attr.clone()
    if (attr == attr1) {
        println("pass6")
    }
    if (attr.hashCode() == attr1.hashCode()) {
        println("pass7")
    }
    var attr2: Attribute = Attribute("key", "value1", Attributes())
    if (attr != attr2) {
        println("pass8")
    }

    return 0
}
```

执行结果如下：

```shell
pass1
pass2
pass3
pass4
pass5
pass6
pass7
pass8
```

#### class Attributes

```cangjie
from soup4cj import soup4cj.*

main(): Int64 {
    var attributes1: Attributes = Attributes()
    attributes1.put("Tot", "a&p")
    attributes1.put("Hello", "There")
    attributes1.put("data-name", "Jsoup")
    if (attributes1.size == 3) {
        println("pass1")
    }
    if (attributes1.get("Tot").equals("a&p")) {
        println("pass2")
    }
    attributes1.remove("Tot")
    if (attributes1.get("Tot").equals("")) {
        println("pass3")
    }
    if (attributes1.size == 2) {
        println("pass4")
    }
    if (attributes1.get("HELLO").equals("")) {
        println("pass5")
    }
    if (attributes1.getIgnoreCase("HELLO").equals("There")) {
        println("pass6")
    }
    if (!attributes1.hasKey("HELLO")) {
        println("pass7")
    }
    if (attributes1.hasKeyIgnoreCase("HELLO")) {
        println("pass8")
    }
    if (attributes1.dataSize == 1) {
        println("pass9")
    }
    if (attributes1.getData("name").getOrThrow().equals("Jsoup")) {
        println("pass10")
    }
    var attr: Attribute = Attribute("key", "value &")
    attributes1.put(attr)
    if (attributes1.size == 3) {
        println("pass11")
    }
    if (!attributes1.isEmpty()) {
        println("pass12")
    }
    if (attributes1.toString() == attributes1.html()) {
        println("pass13")
    }
    if (attributes1.hasDeclaredValueForKeyIgnoreCase("key")) {
        println("pass14")
    }
    var attributes2: Attributes = attributes1.clone()
    if (attributes1 == attributes2) {
        println("pass15")
    }
    var attributes3: Attributes = Attributes()
    if (attributes1 != attributes3) {
        println("pass16")
    }

    return 0
}
```

执行结果如下：

```shell
pass1
pass2
pass3
pass4
pass5
pass6
pass7
pass8
pass9
pass10
pass11
pass12
pass13
pass14
pass15
pass16
```