# 写作指南

## 最小文档

把下面的内容放在与 `lib.typ` 同级的文件中即可编译。`meta.title` 是必填字符串，其余字段可留空。所有代码标识符都使用英文。中文可以写在字符串、正文和注释中。

```typst
#import "lib.typ": thesis

#let meta = (
  title: "论文题目示例",
  college: "示例学院",
  major: "示例专业",
  class-name: "示例班级",
  author: "示例学生",
  advisor: "示例教师",
  date: "20XX 年 X 月",
)

#show: thesis.with(
  meta,
  style: (blank-pages: false),
  abstract: [中文摘要示例。],
  keywords: ("示例", "排版"),
  abstract-en: [An example abstract.],
  keywords-en: ("example", "layout"),
)

= 第一章标题
== 第一节标题
=== 小节标题

这里是正文。
```

`title-en` 可选，填写后印在英文摘要标题下方。`student-id` 仅用于独立表单，按字符串填写可保留开头的零。PDF 标题取自 `title`，模板不会把姓名和学号写入 PDF 作者字段。封面中填写的文字仍会出现在页面上。

省略某种语言的摘要时，对应页一起省略。`abstract: []` 则保留一张空摘要页。关键词只有一个时，数组中保留末尾逗号，例如 `keywords: ("示例",)`。目录自动包含摘要、正文和文后章节。

## 图片、表格与公式

下面的片段接在最小文档正文后面。`main.typ` 已集中导入所需函数。

```typst
#import "lib.typ": three-line-table, long-table, back-section

#figure(
  image("assets/examples/samples.svg", width: 80%, alt: "六次采样的两条折线"),
  caption: [两组样本],
) <fig:lines>

#figure(
  three-line-table(
    columns: (1fr, 1fr), header: ([组别], [平均值]),
    [A], [7], [B], [6],
  ),
  caption: [样本均值],
) <tbl:means>

$ overline(x) = 1/n sum_(i=1)^n x_i $ <eq:average>
$ n = 6 $ <->

用 @eq:average 复核 @fig:lines 与 @tbl:means 的数值。
```

标签与引用使用完全相同的英文键。图片、表格、公式分别独立计数。新章从 1 开始，引用前后章节时显示目标所在章的编号。`<->` 跳过当前公式的编号。自绘图形或组合内容可在 `figure` 中指定 `kind: image` 或 `kind: table`。

## 跨页三线表

`long-table` 已经包含图表容器，标签直接加在函数调用之后。不要在外层再套 `figure`、`box` 或禁止分页的 `block`。数组展开操作符 `..` 将每组数据交给表格。

```typst
#long-table(
  columns: (1fr, 2fr),
  header: ([序号], [内容]),
  caption: [分页演示],
  ..range(60).map(i => (str(i + 1), [演示值])),
) <tbl:rows>

跨页数据见 @tbl:rows 。
```

续页自动重复表号和表头。`three-line-table` 和 `long-table` 都可传入 `inset`、`align`、`top-stroke`、`header-stroke` 来调整单元格和横线。

## 文后部分

`back-section` 适用于参考文献、致谢、附录等不带章节序号的标题。书目文件采用 Hayagriva YAML，实例使用 Typst 自带的 GB/T 7714—2015 数字顺序样式。以下片段与前面的示例连用。

```typst
演示引文 @sample-guide 。

#back-section([参考文献])[
  #bibliography("assets/examples/references.yml", title: none, style: "gb-7714-2015-numeric")
]

#back-section([致　谢])[致谢内容。]
#back-section([附录 A　补充材料])[附录正文。]
```

## 独立表单

直接编辑 [proposal.typ](../proposal.typ) 和 [midterm.typ](../midterm.typ)，分别编译。它们独立控制页面，不要在同一文件内再应用 `thesis`。签名、评语和审批意见留给指导教师填写。

### 开题报告

```typst
#import "lib.typ": proposal

#import "info.typ": meta

#proposal(
  meta,
  sources: ("teaching",),
  outcomes: ("thesis", "software"),
  rationale: [填写选题依据、目的意义和主要参考文献。],
  plan: [填写研究内容、进度安排和特色。],
)
```

| 选项组 | 英文键及表中显示文字 |
| --- | --- |
| `sources` | `research` 科研课题、`practice` 社会生产实际、`teaching` 教学实践（含实验）、`other` 其它 |
| `outcomes` | `design` 毕业设计、`thesis` 毕业论文、`hardware` 硬件、`software` 软件、`drawings` 图纸 |

### 中期检查

```typst
#import "lib.typ": midterm

#import "info.typ": meta

#midterm(
  meta,
  progress: [填写进度情况。],
  results: [填写阶段性成果。],
  issues: [填写主要问题及解决方法。],
)
```

两份表均可传入 `style`。三个入口共用 [info.typ](../info.typ) 中的 `meta`，修改后请重新编译。
