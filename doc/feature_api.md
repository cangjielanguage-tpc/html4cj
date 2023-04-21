# soup4cj

## HTML文档结构节点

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
     * 获取属性密钥
     *
     * @返回值 属性键
     */
    public func getKey(): String

    /*
     * 设置属性键
     *
     * @参数 key 新密钥；不得为None
     */
    public func setKey(key: String): Unit

    /*
     * 获取属性值。如果未设置值，将返回一个空字符串。
     *
     * @返回值 属性值
     */
    public func getValue(): String

    /*
     * 检查此属性是否有值。
     *
     * @返回值 如果这是一个布尔属性/没有值的属性
     */
    public func hasDeclaredValue(): Bool

    /*
     * 设置属性值。
     *
     * @参数 val 新的属性值；可以为None（设置启用的布尔属性）
     * @返回值 the 上一个值（如果为None；空字符串）
     */
    public func setValue(val: ?String): String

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
     * 检查此属性名称是否在HTML5中定义为布尔属性
     *
     * @参数 key 属性键
     * @返回值 是定义过的属性为true，不是定义过的属性为false
     */
    public static func isBooleanAttribute(key: String): Bool

    /*
     * 对比入参对象和当前对象是否相等
     *
     * @参数 o 入参对象
     * @返回值 相等为true，不相等为false
     */
    public func equals(o: ?Attribute): Bool

    /*
     * hash值
     *
     * @返回值 对象的hash值
     */
    @overflowWrapping
    public override func hashCode(): Int64

    /*
     * 克隆当前对象，返回新的对象
     *
     * @返回值 新的对象
     */
    public func clone(): Attribute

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
     * 添加新属性。如果属性键已经存在，将会替换属性值。
     *
     * @参数 attribute 单个属性
     * @返回值 当前属性
     */
    public func put(attribute: Attribute): Attributes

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
     * 将传入集合中的所有属性添加到此集合中
     *
     * @参数 incoming 传入集合
     */
    public func addAll(incoming: Attributes): Unit
    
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
    public func dataset(): HashMap<String, ?String>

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
     * 对比入参对象和当前对象是否相等
     *
     * @参数 o 入参对象
     * @返回值 相等为true，不相等为false
     */
    public func equals(o: ?Attributes): Bool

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
}
```

#### class AttributesIterator

```cangjie
public class AttributesIterator <: Iterator<Attribute> {  
    /*
    * 返回当前对象的迭代器
    *
    * @返回值 前对象的迭代器
    */
    public override func iterator(): Iterator<Attribute>

    /*
    * 如果有数据返回下一条数据，没有数据返回None
    *
    * @返回值 返回下一条数据
    */
    public override func next(): Option<Attribute>
}
```

### 示例

#### class Attributes

```cangjie
from soup4cj import soup4cj.*

main(): Int64 {
    var attributes1: Attributes = Attributes()
    attributes1.put("Tot", "a&p")
    attributes1.put("Hello", "There")
    attributes1.put("data-name", "Soup4cj")
    if (attributes1.size() == 3) {
        println("pass")
    }

    return 0
}
```

## 其他

### 介绍

### 主要接口

#### class StringUtil

```cangjie
public class StringUtil {
    /*
    * 用分隔符连接字符串集合
    *
    * @参数 strings 字符串对象的集合
    * @参数 sep 分隔字符串，放置在字符串之间
    * @返回值 返回连接字符串
    */
    public static func join(strings: Collection<String>, sep: String): String

    /*
     * 用分隔符连接字符串数组
     *
     * @param strings  string字符串对象的集合
     * @param sep 分割字符串，放置在字符串之间
     * @return 返回连接字符串
     */
    public static func join(strings: Array<String>, sep: String): String

    /*
     * 返回空格填充（最大为默认值30）
     *
     * @param width  所需的填充值(必须要大于等于0，超出30不生效)
     * @return 返回空格字符串
     */
    public static func padding(width: Int64): String

    /*
     * 返回空格填充，最大值为maxPaddingWidth
     *
     * @param width  所需的填充值(必须要大于等于0，超出maxPaddingWidth不生效)
     * @param maxPaddingWidth 最大填充值（必须要大于等于-1，-1代表不限制长度）
     * @return 返回空格字符串
     */
    public static func padding(width: Int64, maxPaddingWidth: Int64): String

    /*
     * 测试字符串是否全是空格、\t、\n、\f、\r，或空字符串
     *
     * @param string  string字符串
     * @return 全部是空格、\t、\n、\f、\r、空字符串返回true，不全部是返回false
     */
    public static func isBlank(string: String): Bool

    /*
     * 测试字符串是否以换行符开头(\n)
     *
     * @param string  string字符串
     * @return 如果它的第一个字符是换行符返回true，不是则返回false
     */
    public static func startsWithNewline(string: String): Bool

    /*
     * 测试字符串是否全是数字
     *
     * @param string  string字符串
     * @return 全部是数组返回true，不全部是返回false
     */
    public static func isNumeric(string: String): Bool
}
```

### 示例