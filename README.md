<div align="center">
<h1>html4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.0.2-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.39.5-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-91.5%25-brightgreen" style="display: inline-block;" />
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
├─ .gitignore
├─ CHANGELOG.md
├─ gitee_gate.cfg
├─ module.json
├─ README.md
├─ README.OpenSource
├─ doc
│   ├─ assets
│   └─ feature_api.md
├─ src
│  └─ html4cj
└─ test
    ├─ HLT
    ├─ htmltests
    ├─ LLT
    └─ LLT_TEST
```

- `doc`  文档目录，用于存放API接口等文档
- `src`  源码目录
- `test` 测试目录
- `test HLT` HLT用例
- `test htmltests` 测试用到的文件
- `test LLT` public接口LLT用例
- `test LLT_TEST` 所有接口的LLT用例


### 接口说明

主要是核心类和成员函数说明，详情见 [API](./doc/feature_api.md)

## <img alt="" src="./doc/assets/readme-icon-compile.png" style="display: inline-block;" width=3%/> 使用说明

### 编译

#### linux环境编译

编译描述和具体shell命令

```shell
git clone https://gitee.com/HW-PLLab/html4cj.git;
git clone https://gitee.com/HW-PLLab/testJekins.git;
cd html4cj;
cp -r ../testJekins/src/ci_test .;

python3 ci_test/main.py build   ---> 编译
python3 ci_test/main.py test;   ---> 执行 test/LLT 用例 
```

#### Window环境编译

编译描述和具体cmd命令

```git bash here
git clone https://gitee.com/HW-PLLab/html4cj.git;
```

```cmd
cd html4cj
cpm build -V   ---> 编译
cpm test - V   ---> 执行 test/LLT 用例 
```

### 功能示例

#### 属性

示例代码如下：

```cangjie
from html4cj import html4cj.*

main(): Int64 {
    var doc: Document = Html4cj.parse("<a href=/foo>Hello</a>", "https://jsoup.org/")
    var a: Element = doc.select("a").first().getOrThrow()
    if (a.attr("href") == "/foo") {
        println("pass1")
    }
    if (a.attr("abs:href") == "https://jsoup.org/foo") {
        println("pass2")
    }
    if (a.hasAttr("abs:href")) {
        println("pass3")
    }
    if (a.hasAttr("abs:href")) {
        println("pass3")
    }
    if (a.baseUri() == "https://jsoup.org/") {
        println("pass4")
    }
    if (a.nodeName() == "a") {
        println("pass5")
    }
    if (a.html() == "Hello") {
        println("pass6")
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
```

## <img alt="" src="./doc/assets/readme-icon-contribute.png" style="display: inline-block;" width=3%/> 参与贡献

欢迎给我们提交PR，欢迎给我们提交Issue，欢迎参与任何形式的贡献。