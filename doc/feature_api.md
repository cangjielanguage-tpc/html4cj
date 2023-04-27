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
     * 检查此属性名称是否在HTML5中定义为布尔属性
     *
     * @参数 key 属性键
     * @返回值 是定义过的属性为true，不是定义过的属性为false
     */
    public static func isBooleanAttribute(key: String): Bool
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
     * 按属性键移除属性。
     *
     * @参数 要删除的属性键
     */
    public func remove(key: String): Unit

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
    * 在键上加一个反斜杠
    *
    * @参数 key 要添加的密钥
    * @返回值 添加后返回值
    */
    public static func internalKey(key: String): String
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
    if(attr.getKey().equals("key")){
        println("pass3")
    }
    if(attr.getValue().equals("value &")){
        println("pass4")
    }
    if(attr.hasDeclaredValue()){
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
    if(attributes1.get("Tot").equals("a&p")){
        println("pass2")
    }
    attributes1.remove("Tot")
    if(attributes1.get("Tot").equals("")){
        println("pass3")
    }
    if (attributes1.size == 2) {
        println("pass4")
    }
    if(attributes1.get("HELLO").equals("")){
        println("pass5")
    }
    if(attributes1.getIgnoreCase("HELLO").equals("There")){
        println("pass6")
    }
    if(!attributes1.hasKey("HELLO")){
        println("pass7")
    }
    if(attributes1.hasKeyIgnoreCase("HELLO")){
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
}
```

### 示例

#### class StringUtil

```cangjie
from soup4cj import soup4cj.*
from std import collection.ArrayList

main(): Int64 {
    if (StringUtil.join(ArrayList<String>([""]), " ").equals("")) {
        println("pass1")
    }
    if (StringUtil.padding(0).equals("")) {
        println("pass2")
    }
    if (StringUtil.isBlank("")) {
        println("pass3")
    }

    return 0
}
```

执行结果如下：

```shell
pass1
pass2
pass3
```