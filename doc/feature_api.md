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

## HTML文档结构节点 - HTML元素Element

### 介绍

### 主要接口

#### class SrcRange

```cangjie
/*
* 跟踪原始输入源中节点开始或结束的角色位置
*/
public class SrcRange <: Hashable & Equatable<SrcRange> & ToString {
    /*
     * 创建一个具有起始位置和结束位置的新范围。
     *
     * @参数 start 起始位置。
     * @参数 end 结束位置。
     */
    public init(start: SrcPosition, end: SrcPosition)

    /*
     * 获取此节点的起始位置。
     *
     * @返回值 起始位置。
     */
    public func start(): SrcPosition

    /*
     * 获取此节点的结束位置。
     *
     * @返回值 结束位置。
     */
    public func end(): SrcPosition

    /*
     * 测试在分析过程中是否跟踪了此源范围。
     *
     * @返回值 如果在解析过程中跟踪了这一点，则返回true，否则返回false
     */
    public func isTracked(): Bool

    /*
     * hash值
     *
     * @返回值 对象的hash值
     */
    @overflowWrapping
    public override func hashCode(): Int64

    /*
     * 获取此SrcRange的String表示形式
     *
     * @返回值 字符串
     */
    public override func toString(): String
   
    /*
     * 对比入参对象和当前对象是否不相等
     *
     * @参数 that 入参对象
     * @返回值 不相等为true，相等为false
     */
    public operator func !=(that: SrcRange): Bool
  
    /*
     * 对比入参对象和当前对象是否相等
     *
     * @参数 that 入参对象
     * @返回值 相等为true，不相等为false
     */
    public operator func ==(that: SrcRange): Bool
}
```

#### class SrcPosition

```cangjie
/*
* 跟踪原始输入源中节点开始或结束的角色位置
*/
public class SrcPosition <: Hashable & Equatable<SrcPosition> & ToString {    
    /*
     * 创建一个新的SrcPositionn对象。
     *
     * @参数 pos 位置索引
     * @参数 lineNumber 行号
     * @参数 columnNumber 列编号
     */
    public init(pos: Int64, lineNumber: Int64, columnNumber: Int64)
    
    /*
     * 获取读取此位置的原始输入源的位置索引
     *
     * @返回值 位置索引
     */
    public func pos(): Int64
    
    /*
     * 获取读取此位置的原始输入源的行号
     *
     * @返回值 行号
     */
    public func lineNumber(): Int64
    
    /*
     * 获取读取此位置的原始输入源的列
     *
     * @返回值 列
     */
    public func columnNumber(): Int64
    
    /*
     * 测试在分析过程中是否跟踪了此位置。
     *
     * @返回值 如果在解析过程中跟踪了这一点，则返回true，否则返回false
     */
    public func isTracked(): Bool
    
    /*
     * 获取此位置的字符串表示形式，格式为{line,column:pos}
     *
     * @返回值 返回字符串
     */
    public override func toString(): String
    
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
     * @参数 that 入参对象
     * @返回值 不相等为true，相等为false
     */
    public operator func !=(that: SrcPosition): Bool
  
    /*
     * 对比入参对象和当前对象是否相等。
     *
     * @参数 that 入参对象。
     * @返回值 相等为true，不相等为false。
     */
    public operator func ==(that: SrcPosition): Bool
}
```

#### class Element

```cangjie
/*
* HTML元素由标记名、属性和子节点（包括文本节点和其他元素）组成。
* 从元素中，您可以提取数据、遍历节点图和操作HTML。
*/
public open class Element <: Node & Equatable<Element> {
    /*
     * 构造方法
     *
     * @参数 tag 标签名称
     */
    public init(tag: String)

    /*
     * 构造方法
     *
     * @参数 tag 标签名称
     * @参数 baseUri 基本URI
     * @参数 attributesValue 初始属性
     */
    public init(tag: Tag, baseUri: ?String, attributesValue: ?Attributes)

    /*
     * 构造方法
     *
     * @参数 tag 标签名称
     * @参数 baseUri 基本URI
     */
    public init(tag: Tag, baseUri: ?String)

    /*
    * 获取当前节点元素的所有属性。
    *
    * @返回值 属性
    */
    public override func attributes(): Attributes

    /*
    * 获取应用于当前节点的基本URI。
    *
    * @返回值 基本URI
    */
    public override func baseUri(): String

    /*
    * 获取当前节点包含的子节点数。
    *
    * @返回值 子节点数。
    */
    public override func childNodeSize(): Int64

    /*
    * 获取当前节点的节点名称。
    *
    * @返回值 节点名称。
    */
    public open override func nodeName(): String

    /*
    * 获取当前节点的标记名称。
    *
    * @返回值 标记名称。
    */
    public func tagName(): String

    /*
    * 获取当前节点的规范化名称。
    *
    * @返回值 规范化名称。
    */
    public override func normalName(): String

    /*
    * 获取当前节点的标记。
    *
    * @返回值 当前节点的标记。
    */
    public func tag(): Tag

    /*
    * 判断当前节点是否为块级结构
    *
    * @返回值 否为块级结构
    */
    public func isBlock(): Bool

    /*
    * 获取当前节点的id属性。
    *
    * @返回值 id属性，如果不存在为""
    */
    public func id(): String

    /*
     * 如果attributeValue为false，删除这条属性，如果attributeValue为true，添加这条属性，这条属性的值为None
     *
     * @参数 key 区分大小写的属性键（不为None）
     * @参数 value 布尔值
     * @返回值 当前节点
     */
    public func attr(attributeKey: String, attributeValue: Bool): Element

    /*
     * 获取当前节点的HTML5自定义数据属性。当前节点中每个具有以“data-”开头的键的属性都包含在数据集中。
     *
     * @返回值 “data-”开头迭代器
     */
    public func dataset(): Iterator<(String, ?String)>

    /*
     * 获取当前节点的父节点
     *
     * @返回值 当前节点的父节点
     */
    public func parentElement(): ?Element

    /*
     * 获取当前节点在index位置的子节点
     *
     * @参数 index 位置
     * @返回值 当前节点在index位置的子节点
     */
    public func child(index: Int64): Element

    /*
     * 获取当前节点子节点的数量
     *
     * @返回值 当前节点子节点的数量
     */
    public func childrenSize(): Int64

    /*
     * 在当前节点的子节点的末尾插入一个节点。传入节点将被重新设置为父节点。
     *
     * @参数 child 子节点
     * @返回值 当前节点
     */
    public func appendChild(child: Node): Element

    /*
     * 在当前节点的子节点的末尾插入节点列表。
     *
     * @参数 child 子节点列表
     * @返回值 当前节点
     */
    public func appendChildren(children: Collection<Node>): Element

    /*
     * 将当前节点添加到提供的父节点中，作为其下一个子节点。
     *
     * @参数 parent 提供的父节点
     * @返回值 当前节点
     */
    public func appendTo(parent: Element): Element

    /*
     * 将传入的节点添加到当前节点的子节点开头
     *
     * @参数 child 子节点
     * @返回值 当前节点
     */
    public func prependChild(child: Node): Element

    /*
     * 将传入的节点列表添加到当前节点的子节点开头
     *
     * @参数 children 子节点列表
     * @返回值 当前节点
     */
    public func prependChildren(children: Collection<Node>): Element

    /*
     * 将传入的子节点插入到当前节点指定索引处的子结点中。
     *
     * @参数 index 插入索引
     * @参数 children 子节点列表
     * @返回值 当前节点
     */
    public func insertChildren(index: Int64, children: Collection<Node>): Element

    /*
     * 将传入的子节点插入到当前节点指定索引处的子结点中。
     *
     * @参数 index 插入索引
     * @参数 children 子节点列表
     * @返回值 当前节点
     */
    public func insertChildren(index: Int64, children: Array<Node>): Element

    /*
     * 删除元素的所有子节点。
     *
     * @返回值 当前节点
     */
    public override func empty(): Element

    /*
    * 清除此节点中的所有属性。
    *
    * @返回值 当前节点
    */
    public override func clearAttributes(): Element

    /*
    * 从该节点中删除一个属性。
    *
    * @参数 attributeKey 要删除的属性。
    * @返回值 当前节点
    */
    public override func removeAttr(attributeKey: String): Element

    /*
    * 获取此节点的根节点
    *
    * @返回值 此节点的根节点。
    */
    public override func root(): Element
    
    /*
     * 对比入参对象和当前对象是否不相等
     *
     * @参数 that 入参对象
     * @返回值 不相等为true，相等为false
     */
    public operator func !=(that: Element): Bool

    /*
     * 对比入参对象和当前对象是否相等
     *
     * @参数 that 入参对象
     * @返回值 相等为true，不相等为false
     */
    public operator func ==(that: Element): Bool
}
```

### 示例

#### class SrcRange

```cangjie
from soup4cj import soup4cj.*

main(): Int64 {
    var srcPosition: SrcPosition = SrcPosition(10, 1, 1)
    var srcPosition1: SrcPosition = SrcPosition(20, 2, 2)
    var srcRange: SrcRange = SrcRange(srcPosition, srcPosition1)
    if (srcRange.start() == srcPosition) {
        println("pass1")
    }    
    if (srcRange.end() == srcPosition1) {
        println("pass2")
    }   
    if (srcRange.isTracked()) {
        println("pass3")
    }
    if (srcRange == srcRange) {
        println("pass4")
    }
    if (srcRange.toString() == "1,1:10-2,2:20") {
        println("pass5")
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
```

#### class SrcPosition

```cangjie
from soup4cj import soup4cj.*

main(): Int64 {
    var srcPosition: SrcPosition = SrcPosition(10, 1, 1)
    var srcPosition1: SrcPosition = SrcPosition(20, 2, 2)
    if (srcPosition != srcPosition1) {
        println("pass1")
    }  
    if (srcPosition.pos() == 10) {
        println("pass2")
    } 
    if (srcPosition.lineNumber() == 1) {
        println("pass3")
    } 
    if (srcPosition.columnNumber() == 1) {
        println("pass4")
    } 
    if (srcPosition.isTracked()) {
        println("pass5")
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
```

#### class Element

```cangjie
from soup4cj import soup4cj.*

main(): Int64 {
    let p1: Tag = Tag.valueOf("P")
    var element1: Element = Element(p1, "")
    if (element1.baseUri() == "") {
        println("pass1")
    }
    if (element1.childNodeSize() == 0) {
        println("pass2")
    }
    if (element1.nodeName() == "P") {
        println("pass3")
    }
    if (element1.tag() == p1) {
        println("pass4")
    }
    if (element1.tagName() == "P") {
        println("pass5")
    }
    if (element1.isBlock()) {
        println("pass6")
    }
    var attributes2: Attributes = Attributes()
    attributes2.put("id", "1")
    attributes2.put("class", "html")
    let p2: Tag = Tag.valueOf("P")
    var element2: Element = Element(p2, "", attributes2)
    if (element2.id() == "1") {
        println("pass7")
    }
    element2.id("2")
    if (element2.id() == "2") {
        println("pass8")
    }
    var element3: Element = Element("body")
    var element4: Element = Element("p0")
    var element5: Element = Element("p1")
    var element6: Element = Element("p2")
    var element7: Element = Element("p3")
    var element8: Element = Element("p4")
    element3.appendChild(element4)
    element3.appendChild(element5)
    element3.prependChild(element6)
    if (element3.childrenSize() == 3) {
        println("pass9")
    }
    element4.before(element7)
    element4.after(element8)
    if (element3.childrenSize() == 5) {
        println("pass10")
    }
    element3.empty()
    if (element3.childrenSize() == 0) {
        println("pass11")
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
```

## HTML文档结构节点 - HTML 文档Document

### 介绍

### 主要接口

#### class DocumentOutputSettings

```cangjie
/*
* 设置文档工具类
*/
public class DocumentOutputSettings {
    /*
     * 构造方法。
     */
    public init()

    /*
    * 获取文档的当前HTML转义模式。
    *
    * @返回值 文档的当前转义模式。
    */
    public func escapeMode(): EscapeMode

    /*
     * 设置文档的当前HTML转义模式。
     *
     * @参数 escapeModeValue HTML转义模式。
     * @返回值 文档的输出设置。
     */
    public func escapeMode(escapeModeValue: EscapeMode): DocumentOutputSettings

    /*
     * 获取文档的当前输出字符集。
     *
     * @返回值 文档的当前字符集。
     */
    public func charset(): String

    /*
     * 设置文档的当前输出字符集。
     *
     * @参数 coreCharset 字符集。
     * @返回值 文档的输出设置。
     */
    public func charset(coreCharset: String): DocumentOutputSettings

    /*
     * 获取文档的当前输出语法。
     *
     * @返回值 当前输出语法。
     */
    public func syntax(): Syntax

    /*
     * 设置文档的当前输出语法。
     *
     * @参数 syntaxValue 输出语法。
     * @返回值 文档的输出设置。
     */
    public func syntax(syntaxValue: Syntax): DocumentOutputSettings

    /*
     * 是否启用了漂亮打印。默认值为true。如果禁用，HTML输出方法将不会重新格式化输出，并且输出通常看起来像输入。
     *
     * @返回值 启用了漂亮打印为true，否则为false。
     */
    public func prettyPrint(): Bool

    /*
     * 设置是否启用了漂亮打印。
     *
     * @参数 prettyPrintValue 是否启用了漂亮打印。
     * @返回值 文档的输出设置。
     */
    public func prettyPrint(prettyPrintValue: Bool): DocumentOutputSettings

    /*
     * 是否启用了大纲模式。默认值为false。如果启用，HTML输出方法将所有标记视为块。
     *
     * @返回值 启用了大纲模式为true，否则为false。
     */
    public func outline(): Bool

    /*
     * 设置是否启用大纲模式。
     *
     * @参数 outlineMode 是否启用大纲模式。
     * @返回值 文档的输出设置。
     */
    public func outline(outlineMode: Bool): DocumentOutputSettings

    /*
     * 获取当前标记缩进量，在漂亮打印时使用。
     *
     * @返回值 当前标记缩进量。
     */
    public func indentAmount(): Int64

    /*
     * 设置当前标记缩进量。
     *
     * @参数 indentAmount 标记缩进量。
     * @返回值 文档的输出设置。
     */
    public func indentAmount(indentAmount: Int64): DocumentOutputSettings

    /*
     * 获取当前的最大填充量，在漂亮的打印时使用，这样嵌套非常深的节点就不会得到疯狂的填充量。
     *
     * @返回值 当前的最大填充量。
     */
    public func maxPaddingWidth(): Int64

    /*
     * 设置最大填充量。
     *
     * @参数 maxPaddingWidthValue 最大填充量。
     * @返回值 文档的输出设置
     */
    public func maxPaddingWidth(maxPaddingWidthValue: Int64): DocumentOutputSettings

    /*
     * 克隆当前对象，返回新的对象
     *
     * @返回值 新的对象
     */
    public func clone(): DocumentOutputSettings
}
```

### 示例

#### class DocumentOutputSettings

```cangjie
from soup4cj import soup4cj.*

main(): Int64 {
    var documentOutputSettings: DocumentOutputSettings = DocumentOutputSettings()
    if (EscapeMode.base == documentOutputSettings.escapeMode()) {
        println("pass1")
    }
    documentOutputSettings.escapeMode(EscapeMode.xhtml)
    if (EscapeMode.xhtml == documentOutputSettings.escapeMode()) {
        println("pass2")
    }
    if ("UTF-8" == documentOutputSettings.charset()) {
        println("pass3")
    }
    documentOutputSettings.charset("ASCII")
    if ("ASCII" == documentOutputSettings.charset()) {
        println("pass4")
    }
    if (Syntax.htmlSyntax == documentOutputSettings.syntax()) {
        println("pass5")
    }
    documentOutputSettings.syntax(Syntax.xmlSyntax)
    if (Syntax.xmlSyntax == documentOutputSettings.syntax()) {
        println("pass6")
    }
    if (documentOutputSettings.prettyPrint()) {
        println("pass7")
    }
    documentOutputSettings.prettyPrint(false)
    if (!documentOutputSettings.prettyPrint()) {
        println("pass8")
    }
    if (!documentOutputSettings.outline()) {
        println("pass9")
    }
    documentOutputSettings.outline(true)
    if (documentOutputSettings.outline()) {
        println("pass10")
    }
    if (1 == documentOutputSettings.indentAmount()) {
        println("pass11")
    }
    documentOutputSettings.indentAmount(10)
    if (10 == documentOutputSettings.indentAmount()) {
        println("pass12")
    }
    if (30 == documentOutputSettings.maxPaddingWidth()) {
        println("pass13")
    }
    documentOutputSettings.maxPaddingWidth(10)
    if (10 == documentOutputSettings.maxPaddingWidth()) {
        println("pass14")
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
```

## html解析 - HTML标签

### 介绍

### 主要接口

#### class ParseSettings

```cangjie
/*
* 标签属性设置工具类
*/
public class ParseSettings{
    /*
     * 构造函数
     *
     * @param tag       是否保留标签大小写
     * @param attribute 是否保留属性大小写
     */
    public init(tag:Bool, attribute:Bool)
    
     /*
     * 是否保留标记名称大小写
     *
     * @return 是否保留标记名称大小写
     */
    public func preserveTagCase(): Bool
    
     /*
     * 是否保留属性大小写
     *
     * @return 是否保留属性大小写
     */
    public func preserveAttributeCase(): Bool
    
     /*
     * 标签规范化, 去首尾空白, 大小写转换
     *
     * @param name 需要处理的字符串
     * @return 转换过后的字符串
     */
    public func normalizeTag(name:String): String
    
    /*
     * 属性规范化, 去首尾空白, 大小写转换
     *
     * @param name 需要处理的字符串
     * @return 转换过后的字符串
     */
    public func normalizeAttribute(name:String): String
}
```

#### class Tag

```cangjie
/*
* HTML标签tag
*/
public class Tag <: Equatable<Tag> & ToString & Hashable{
    /*
     * 获取标签
     *
     * @param tagName 标签名
     * @param settings 大小写设置
     * @return 当前tag
     */
    public static func valueOf(tagName: String, settings: ParseSettings): Tag
    
    /*
     * 获取标签, 保留大小写
     *
     * @param tagName 标签名, 保留大小写
     * @return The tag
     */
    public static func valueOf(tagName: String): Tag
    
    /*
     * 标签名
     *
     * @return the tag's name
     */
    public func getName(): String
    
    /*
     * 标准标签名(小写)
     *
     * @return the tag's normal name.
     */
    public func normalName(): String
    
    /*
     * 是否block tag.
     *
     * @return if block tag
     */
    public func isBlock(): Bool
    
    /*
     * 是否以block/inline形式格式化
     *
     * @return Bool
     */
    public func formatAsBlock(): Bool
    
    /*
     * 是否inline tag.
     *
     * @return Bool
     */
    public func isInline(): Bool
    
    /*
     * 是否空标签
     *
     * @return Bool
     */
    public func isEmpty(): Bool
    
    /*
     * 是否self-closing标签
     *
     * @return Bool
     */
    public func isSelfClosing(): Bool
    
    /*
     * 是否预定义标签
     *
     * @return if a known tag
     */
    public func isKnownTag(): Bool
    
    /*
     * 是否预定义标签
     *
     * @param tagName name of tag
     * @return if known HTML tag
     */
    public static func checkKnownTag(tagName: String): Bool
    
    /*
     * 是否保留空白
     *
     * @return if preserve whitespace
     */
    public func preserveWhitespace(): Bool
    
    /*
     * 是否表示与窗体关联的控件. E.g. input, textarea, output
     *
     * @return if associated with a form
     */
    public func isFormListed(): Bool
    
    /*
     * 是否表示应与表单一起提交的元素. E.g. input, option
     *
     * @return if submittable with a form
     */
    public func isFormSubmittable(): Bool    
      
    /*
     * 对比入参对象和当前对象是否相等。
     *
     * @参数 that 入参对象。
     * @返回值 相等为true，不相等为false。
     */
    public operator func ==(tag: Tag): Bool
       
    /*
     * 对比入参对象和当前对象是否不相等
     *
     * @参数 that 入参对象
     * @返回值 不相等为true，相等为false
     */
    public operator func !=(tag: Tag): Bool
        
    /*
     * hash值
     *
     * @返回值 对象的hash值
     */
    public override func hashCode(): Int64
        
    /*
     * tagName
     *
     * @返回值 tagName
     */
    public override func toString(): String
}
```

### 示例

#### class ParseSettings

```cangjie
from soup4cj import soup4cj.*

main(): Int64 {
    let bothOn: ParseSettings = ParseSettings(true, true)
    let bothOff: ParseSettings = ParseSettings(false, false)
    if ("IMG" == bothOn.normalizeTag("IMG")) {
        println("pass1")
    }
    if ("ID" == bothOn.normalizeAttribute("ID")) {
        println("pass2")
    }
    if ("img" == bothOff.normalizeTag("IMG")) {
        println("pass3")
    }
    if ("id" == bothOff.normalizeTag("IMG")) {
        println("pass4")
    }
    let parseSettings: ParseSettings = ParseSettings(false, false)
    let normalizedAttribute: String = parseSettings.normalizeAttribute("HIDDEN")
    if ("hidden" == normalizedAttribute) {
        println("pass5")
    }
    if (!ParseSettings.htmlDefault.preserveTagCase()) {
        println("pass6")
    }
    if (!ParseSettings.htmlDefault.preserveAttributeCase()) {
        println("pass7")
    }
    if (ParseSettings.preserveCase.preserveTagCase()) {
        println("pass8")
    }
    if (ParseSettings.preserveCase.preserveAttributeCase()) {
        println("pass9")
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
```

#### class Tag

```cangjiefrom soup4cj import soup4cj.*

main(): Int64 {
    let p1: Tag = Tag.valueOf("P")
    let p2: Tag = Tag.valueOf("p")
    if (p1 == p2) {
        println("pass1")
    }
    let div: Tag = Tag.valueOf("div")
    if (div.isBlock()) {
        println("pass2")
    }
    if (div.formatAsBlock()) {
        println("pass3")
    }
    let p: Tag = Tag.valueOf("p")
    if (p.isBlock()) {
        println("pass4")
    }
    if (!p.formatAsBlock()) {
        println("pass5")
    }
    let img: Tag = Tag.valueOf("img")
    if (img.isInline()) {
        println("pass6")
    }
    if (img.isSelfClosing()) {
        println("pass7")
    }
    if (!img.isBlock()) {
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

## 其他

### 介绍

### 主要接口

#### enum QuirksMode

```cangjie
/*
* 测验标识
*/
public enum QuirksMode <: Equatable<QuirksMode> & ToString {
    | noQuirks // 没有测验
    | quirks // 有测验
    | limitedQuirks // 有限的测验
  
    /*
     * 对比入参对象和当前对象是否相等
     *
     * @参数 that 入参对象
     * @返回值 相等为true，不相等为false
     */
    public operator func ==(that: QuirksMode): Bool
   
    /*
     * 对比入参对象和当前对象是否不相等
     *
     * @参数 that 入参对象
     * @返回值 不相等为true，相等为false
     */
    public operator func !=(that: QuirksMode): Bool

    /*
    * 获取此枚举的值。
    *
    * @返回值 枚举的值
    */
    public override func toString(): String
}
```

#### enum Syntax

```cangjie
/*
* 输出序列化语法。
*/
public enum Syntax <: Equatable<Syntax> & ToString {
    | htmlSyntax // html语法
    | xmlSyntax // xml语法
  
    /*
     * 对比入参对象和当前对象是否相等
     *
     * @参数 that 入参对象
     * @返回值 相等为true，不相等为false
     */
    public operator func ==(that: Syntax): Bool
   
    /*
     * 对比入参对象和当前对象是否不相等
     *
     * @参数 that 入参对象
     * @返回值 不相等为true，相等为false
     */
    public operator func !=(that: Syntax): Bool

    /*
    * 获取此枚举的值。
    *
    * @返回值 枚举的值
    */
    public override func toString(): String
}
```

#### enum EscapeMode

```cangjie
/*
* 输出编码格式
*/
public enum EscapeMode <: Equatable<EscapeMode> & ToString {
    | xhtml // 适用于XHTML输出的受限实体：仅lt、gt、amp和quot。
    | base // 默认HTML输出实体。
    | extended // 完整的HTML实体。
   
    /*
     * 对比入参对象和当前对象是否不相等
     *
     * @参数 that 入参对象
     * @返回值 不相等为true，相等为false
     */
    public operator func !=(that: EscapeMode): Bool
  
    /*
     * 对比入参对象和当前对象是否相等
     *
     * @参数 that 入参对象
     * @返回值 相等为true，不相等为false
     */
    public operator func ==(that: EscapeMode): Bool

    /*
    * 获取此枚举的值。
    *
    * @返回值 枚举的值
    */
    public override func toString(): String
}
```

### 示例

#### enum QuirksMode

```cangjie
from soup4cj import soup4cj.*

main(): Int64 {
    var quirksMode1: QuirksMode = QuirksMode.noQuirks
    var quirksMode2: QuirksMode = QuirksMode.quirks
    var quirksMode3: QuirksMode = QuirksMode.limitedQuirks
    if ("noQuirks" == quirksMode1.toString()) {
        println("pass1")
    }
    if ("quirks" == quirksMode2.toString()) {
        println("pass2")
    }
    if ("limitedQuirks" == quirksMode3.toString()) {
        println("pass3")
    }
    if (quirksMode1 != quirksMode2) {
        println("pass4")
    }
    if (quirksMode3 == quirksMode3) {
        println("pass5")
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
```

#### enum Syntax

```cangjie
from soup4cj import soup4cj.*

main(): Int64 {
    var syntax1: Syntax = Syntax.htmlSyntax
    var syntax2: Syntax = Syntax.xmlSyntax
    if ("htmlSyntax" == syntax1.toString()) {
        println("pass1")
    }
    if ("xmlSyntax" == syntax2.toString()) {
        println("pass2")
    }
    if (syntax1 != syntax2) {
        println("pass3")
    }
    if (syntax2 == syntax2) {
        println("pass4")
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
```

#### enum EscapeMode

```cangjie
from soup4cj import soup4cj.*

main(): Int64 {
    var escapeMode1: EscapeMode = EscapeMode.xhtml
    var escapeMode2: EscapeMode = EscapeMode.base
    var escapeMode3: EscapeMode = EscapeMode.extended
    if ("xhtml" == escapeMode1.toString()) {
        println("pass1")
    }
    if ("base" == escapeMode2.toString()) {
        println("pass2")
    }
    if ("extended" == escapeMode3.toString()) {
        println("pass3")
    }
    if (escapeMode1 != escapeMode2) {
        println("pass4")
    }
    if (escapeMode3 == escapeMode3) {
        println("pass5")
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
```
