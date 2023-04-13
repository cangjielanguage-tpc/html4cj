<div align="center">
<h1>soup4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.0.1-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.38.2-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-74.1%25-red" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

## <img alt="" src="./doc/assets/readme-icon-introduction.png" style="display: inline-block;" width=3%/> 介绍

可用于分析互联网上或本地的的网页资源和HTML标签

### 特性

- 🚀 解析html

- 🚀 节点/元素

- 💪 Selector检索

- 🛠️ 安全过滤

### 路线

<p align="center">
<img src="./doc/assets/milestone.png" width="100%" >
</p>

## <img alt="" src="./doc/assets/readme-icon-framework.png" style="display: inline-block;" width=3%/> 软件架构


### 源码目录

```shell
.
├─ README.md
├─ gitee_gate.cfg
├─ module.json
├─ doc
│   ├─ assets
│   ├─ design.md
│   └─ feature_api.md
├─ src
│  └─ soup4cj
│     ├─ attribute.cj
│     ├─ attributes.cj
│     ├─ c_data_node.cj
│     ├─ change_notifying_array_list.cj
│     ├─ character_reader.cj
│     ├─ collector.cj
│     ├─ combining_evaluator.cj
│     ├─ comment.cj
│     ├─ data_node.cj
│     ├─ document.cj
│     ├─ document_type.cj
│     ├─ element.cj
│     ├─ elements.cj
│     ├─ entities.cj
│     ├─ entities_data.cj
│     ├─ evaluator.cj
│     ├─ form_element.cj
│     ├─ html_tree_builder.cj
│     ├─ html_tree_builder_state.cj
│     ├─ import.cj
│     ├─ leaf_node.cj
│     ├─ linked_list.cj
│     ├─ node.cj
│     ├─ node_filter.cj
│     ├─ node_traversor.cj
│     ├─ node_utils.cj
│     ├─ node_visitor.cj
│     ├─ normalizer.cj
│     ├─ parse_error.cj
│     ├─ parse_settings.cj
│     ├─ parser.cj
│     ├─ pseudo_text_element.cj
│     ├─ query_parser.cj
│     ├─ range.cj
│     ├─ safelist.cj
│     ├─ selector.cj
│     ├─ soup4cj.cj
│     ├─ soup4cj_exception.cj
│     ├─ string_util.cj
│     ├─ structural_evaluator.cj
│     ├─ tag.cj
│     ├─ text_node.cj
│     ├─ token.cj
│     ├─ token_queue.cj
│     ├─ tokeniser.cj
│     ├─ tokeniser_state.cj
│     ├─ tree_builder.cj
│     ├─ util.cj
│     ├─ validate.cj
│     ├─ xml_declaration.cj
│     └─ xml_tree_builder.cj
└─ test
    ├─ HLT
    ├─ htmltests
    └─ LLT
```

- `doc`  文档目录，用于存放设计、API接口等文档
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

功能示例描述:属性添加

示例代码如下：

```cangjie
from soup4cj import soup4cj.*

main(): Int64 {
    var attributes1: Attributes = Attributes()
    attributes1.put("Tot", "a&p")
    attributes1.put("Hello", "There")
    attributes1.put("data-name", "Jsoup")
    if (attributes1.size() == 3) {
        println("pass")
    }

    return 0
}
```

执行结果如下：

```shell
pass
```

## <img alt="" src="./doc/assets/readme-icon-contribute.png" style="display: inline-block;" width=3%/> 参与贡献

欢迎给我们提交PR，欢迎给我们提交Issue，欢迎参与任何形式的贡献。