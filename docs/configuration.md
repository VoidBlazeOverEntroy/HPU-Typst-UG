# 样式配置

只改一篇文档时，优先在 `thesis.with` 中传入 `style`。全局默认值由 [defaults.typ](../config/defaults.typ) 汇总，未知键名会在编译时报告。单项配置也要保留字典的圆括号和冒号。

```typst
#import "lib.typ": thesis
#let meta = (title: "样式示例")
#show: thesis.with(meta, style: (
  blank-pages: false,
  outline-depth: 2,
  figure-numbering: "1.1",
  equation-numbering: "(1.1)",
))
= 样式示例
这里的目录最多显示两级标题。
```

## 页面与段落

默认使用 A4，版心上下边距为 2.54 cm，左右边距为 3.17 cm。详见 [layout.typ](../config/layout.typ)。

| 键 | 默认值 | 用途 |
| --- | --- | --- |
| `paper` | `"a4"` | 纸张 |
| `margin` | `(top: 2.54cm, bottom: 2.54cm, left: 3.17cm, right: 3.17cm)` | 论文页边距，覆盖时传入完整的边距字典 |
| `indent` | `2em` | 正文首行缩进 |
| `leading`、`paragraph-spacing` | `0.8em` | 行间额外空白、段间距 |
| `blank-pages` | `true` | 封面、各摘要及目录后各插一张空白页，空白页不占显示页码 |
| `chapter-break` | `true` | 一级标题从新页开始 |
| `outline-depth` | `3` | 目录最大层级 |
| `header-stroke` | `0.5pt` | 页眉横线粗细 |
| `figure-caption-position`、`table-caption-position` | `bottom`、`top` | 图题和表题位置 |

前置页从第一张摘要或目录开始编号。正文从 1 开始。奇数页显示章节名，偶数页显示学校名和论文类型，奇偶按显示页码判断。

## 字体与封面

[fonts.typ](../config/fonts.typ) 中的 `body-font`、`heading-font`、`form-font`、`mono-font` 分别控制正文、章标题、表单、代码。可以用 `typst fonts` 核对本机字体。字体缺失时，先安装所需字体，或指定本机已有的字体族。

| 用途 | 键 | 字号 |
| --- | --- | --- |
| 正文 | `body-size` | 12 pt |
| 一到三级标题 | `chapter-size`、`section-size`、`subsection-size` | 15、14、12 pt |
| 页眉、页脚 | `header-size`、`footer-size` | 9、10 pt |
| 图表标题与续表 | `caption-size` | 10.5 pt |
| 封面类型、题目、信息栏 | `cover-type-size`、`cover-title-size`、`cover-field-size` | 30、16、14 pt |

`school-name` 和 `thesis-type` 用于页眉、封面和表单。`wordmark: auto` 默认加载校名图，更换学校名时自动改用文本。`wordmark: none` 强制显示文字。也可以传入 `image(...)` 内容。

## 编号

[numbering.typ](../config/numbering.typ) 提供以下格式。图表与公式中的第一个数字代表所在章，第二个数字代表本章内的次序。引用使用同一格式。

| 键 | 默认值 |
| --- | --- |
| `front-numbering` | `"I"` |
| `body-numbering` | `"1"` |
| `heading-numbering` | `"1.1"` |
| `figure-numbering` | `"1-1"` |
| `equation-numbering` | `"(1-1)"` |

## 表单

`form-margin` 控制表单的页边距。`proposal-leading` 与 `midterm-leading` 分别控制开题和中期正文的行间空白。`proposal-title-gap` 与 `midterm-title-gap` 默认是 `auto`，可传入 `-3pt` 或 `3pt` 微调表格与大标题的距离。
