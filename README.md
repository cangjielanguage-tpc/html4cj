<div align="center">
<h1>soup4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.0.1-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.39.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-91.5%25-red" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

## <img alt="" src="./doc/assets/readme-icon-introduction.png" style="display: inline-block;" width=3%/> 介绍

可用于分析互联网上或本地的的网页资源和HTML标签

### 特性

- 🚀 解析html

- 🚀 节点/元素

- 💪 Selector检索

- 🛠️ 安全过滤

## <img alt="" src="./doc/assets/readme-icon-framework.png" style="display: inline-block;" width=3%/> 软件架构


### 源码目录

```shell
.
├─ README.md
├─ gitee_gate.cfg
├─ module.json
├─ doc
│   ├─ assets
│   └─ feature_api.md
├─ src
│  └─ soup4cj
└─ test
    ├─ HLT
    └─ LLT
```

- `doc`  文档目录，用于存放API接口等文档
- `src`  源码目录
- `test` 测试目录

### 接口说明

主要是核心类和成员函数说明，详情见 [API](./doc/feature_api.md)

## <img alt="" src="./doc/assets/readme-icon-compile.png" style="display: inline-block;" width=3%/> 使用说明

### 编译

#### linux环境编译

编译描述和具体shell命令

```shell
git clone https://gitee.com/HW-PLLab/soup4cj.git;
git clone https://gitee.com/HW-PLLab/testJekins.git;
cd soup4cj;
cp -r ../testJekins/src/ci_test .;

python3 ci_test/main.py build   ---> 编译
python3 ci_test/main.py test;   ---> 执行 test/LLT 用例 
```

#### Window环境编译

编译描述和具体cmd命令

```git bash here
git clone https://gitee.com/HW-PLLab/soup4cj.git;
```

```cmd
cd soup4cj
cpm build -V   ---> 编译
cpm test - V   ---> 执行 test/LLT 用例 
```

### 功能示例

#### 属性

功能示例描述:节点属性 - 单个属性

示例代码如下：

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

功能示例描述:节点属性 - 属性列表

示例代码如下：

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

## <img alt="" src="./doc/assets/readme-icon-contribute.png" style="display: inline-block;" width=3%/> 参与贡献

欢迎给我们提交PR，欢迎给我们提交Issue，欢迎参与任何形式的贡献。