#import "lib.typ": thesis, three-line-table, long-table, back-section

// 1. 封面与两份表单共用 info.typ。
#import "info.typ": meta

// 2. 摘要、关键词与文档选项。屏幕阅读时可将 blank-pages 改为 false。
#show: thesis.with(
  meta,
  style: (blank-pages: true),
  abstract: [
    本文用一份可直接编译的毕业论文示例介绍 HPU-Typst-UG 的使用方法。读者先修改共享信息，再编排章节、插图和三线表，最后用一份跨页记录表检查编号与引用。每一节都给出可以在源文件里找到的写法，读者可边修改边对照 PDF。

    本页由 main.typ 中的 abstract 和 keywords 生成。试着先替换这一段，保存后检查中文摘要页和目录。文中的数值和书目均为教学示例。
  ],
  keywords: ("Typst", "毕业论文", "交叉引用", "跨页表格"),
  abstract-en: [
    This tutorial doubles as a working thesis template. It shows how to edit shared
    fields, organize chapters and connect a chart, a table and an equation through
    cross-references. A table spanning two pages demonstrates how column headings
    and table numbers repeat.

    Edit abstract-en and keywords-en in main.typ to replace this summary and its
    keywords. The English title comes from the title-en field in info.typ.
  ],
  keywords-en: ("Typst", "thesis template", "cross-references", "tables"),
)

// 浅灰底区分示例代码和实际输出。只在本示例中使用。
#show raw.where(block: true): it => block(
  width: 100%, fill: rgb("#f3f5f7"), inset: (x: 9pt, y: 5pt),
  above: 6pt, below: 6pt, breakable: false,
)[
  #set par(leading: 0.5em, first-line-indent: 0pt)
  #set text(size: 13pt)
  #it
]

// 3. 正文。一级标题自动另起一页，二、三级标题会进入目录。
= 从第一次编译到写出第一章

== 打开项目并预览

把整个项目解压到工作目录，安装 Typst 后，在 `main.typ` 所在目录打开终端。先运行下面的命令，再打开同目录生成的 `main.pdf`。本例使用 Typst 0.15.1 编译。

```
typst compile main.typ
```

写作时改用 `typst watch main.typ`。让终端保持运行，保存文件后查看 PDF 的变化。按 `Ctrl+C` 结束预览。若提示缺少字体，运行 `typst fonts`，对照 `config/fonts.typ` 检查字体名称。

== 改一次信息，核对三份文档

打开 `info.typ`，在 `meta` 中找到下面三个字段。只改引号中的值，学号保留为字符串，以免开头的零丢失。

```typ
title: "本科毕业论文排版示例",
author: "示例学生",
student-id: "000000000000",
```

试着把题目改成“我的第一份排版练习”，保存后检查封面。开题报告和中期检查也读取这份信息。请在个人副本中填写真实资料，避免把它们提交到公开仓库。

== 写摘要和章节

=== 先替换摘要

在 `main.typ` 的 `thesis.with` 中替换 `abstract` 和 `abstract-en` 方括号内的文字。只有一个关键词时写成 `keywords: ("排版",)`，保留末尾逗号。把 `blank-pages` 改为 `false` 可以关闭前置空白页。

=== 再试一次标题分级

下方代码对应本页实际的章、节和小节。等号后留一个空格，段落之间空一行。修改章名后，回到目录查看变化。

```
= 从第一次编译到写出第一章
== 写摘要和章节
=== 再试一次标题分级
```

下一章会用 @fig:samples 和 @tbl:samples 演示同一组数据的两种写法。点击编号可以直接跳转。

= 插图、三线表和公式

== 插入图片并引用

把图片放入 `assets/examples/`。下面的代码生成 @fig:samples，图题位于下方。将 `68%` 改为 `50%`，保存后观察图片宽度的变化。

```typ
#figure(
  image("assets/examples/samples.svg", width: 68%),
  caption: [首轮两组样本的变化],
) <fig:samples>
```

// 图题在图下方。标签放在 figure 调用之后。
#figure(
  image("assets/examples/samples.svg", width: 68%, alt: "两组样本均在第四次采样达到峰值，A 组为 10，B 组为 8。"),
  caption: [首轮两组样本的变化],
) <fig:samples>

正文中写 `@fig:samples` 就能引用这幅图。标签紧跟右括号，移动图片时要一起移动。新增图片时换一个英文标签，避免重名。

== 用三线表呈现图中的数值

用 `three-line-table` 写表格，再套一层 `figure` 添加表题。`columns` 决定列数和相对宽度，`header` 是表头。先看只保留组别和均值的简写。

```typ
#figure(
  three-line-table(
    columns: (1fr, 1fr), header: ([组别], [均值]),
    [A], [7], [B], [6],
  ),
  caption: [两组均值],
) <tbl:means>
```

在两列之间补上六列读数，就得到 @tbl:samples。

// 表题在表上方。每行提供与列数相同的单元格。
#figure(
  three-line-table(
    columns: (1.3fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1.4fr),
    header: ([组别], [1], [2], [3], [4], [5], [6], [均值]),
    [A], [4], [7], [6], [10], [8], [7], [7],
    [B], [5], [5], [7], [8], [6], [5], [6],
  ),
  caption: [首轮样本读数与算术平均值],
) <tbl:samples>

#pagebreak()
== 写公式并控制编号

正文中的 `$x_i$` 显示为 $x_i$。要让公式单独占一行，在两个美元符号内侧各留一个空格。下面的写法给均值公式加上标签，并在下一句引用它。

```typ
$ overline(x) = 1/n sum_(i=1)^n x_i $ <eq:mean>
算术平均值按 @eq:mean 计算。
```

实际排版效果如下。

$ overline(x) = 1/n sum_(i=1)^n x_i $ <eq:mean>

算术平均值按 @eq:mean 计算。把 A 组数据代入时，只想展示计算过程，可以在公式后写 `<->`。下方算式不会占用编号。

$ overline(x)_A = (4 + 7 + 6 + 10 + 8 + 7) / 6 = 7 $ <->

== 检查交叉引用

源文件中的标签和引用成对出现。下面三行文字展示了同一段源码和它的输出。把光标放到 PDF 的编号上，可以跳转到相应位置。

```typ
从 @fig:samples 读出峰值，
在 @tbl:samples 中核对原始数据，
再用 @eq:mean 计算均值。
```

从 @fig:samples 读出峰值，在 @tbl:samples 中核对原始数据，再用 @eq:mean 计算均值。

+ 在第一幅图前插入一幅新图，给它不同的标签。
+ 重新编译，检查本页和第一章的图片引用是否一同更新。
+ 删除练习用的新图，确认编号恢复。若提示标签不存在，先检查英文拼写、大小写和前缀。

== 引用参考文献

打开 `assets/examples/references.yml`，找到 `sample-guide`。在正文中写 `@sample-guide`，就会得到这样的引文标记 @sample-guide。第二条记录的写法是 `@sample-record`，效果见 @sample-record。

正式写作时，把两条虚构记录替换为实际查阅的资料，同时更新正文中的引用键。文末 `bibliography` 会根据引用生成书目。

= 编排跨页表格

== 让续页重复表头

短表需要外层 `figure`，长表直接调用 `long-table`。下面的 `records` 是由 @tbl:samples 扩展出的 36 行数据。每轮在首轮数值上加 $r-1$，计算规则见 @eq:round。

$ x_(r,i) = x_(1,i) + (r - 1) $ <eq:round>

在源文件中找到 `..records`。两个点把每行数据依次传给表格。表格末尾的 `<tbl:rounds>` 让正文能引用 @tbl:rounds。翻到下一页，检查表号和列名。

// long-table 已包含 figure。跨页时自动生成续表号、列名和横线。
#let series-a = (4, 7, 6, 10, 8, 7)
#let series-b = (5, 5, 7, 8, 6, 5)
#let records = range(36).map(k => {
  let offset = calc.quo(k, 6)
  let i = calc.rem(k, 6)
  let a = series-a.at(i) + offset
  let b = series-b.at(i) + offset
  (str(offset + 1), str(i + 1), str(a), str(b), str(a - b))
})

#long-table(
  caption: [六轮样本记录与组间差值],
  columns: (1fr, 1.2fr, 1fr, 1fr, 1.3fr),
  header: ([轮次], [采样序号], [A 组], [B 组], [组间差值]),
  inset: (x: 7pt, y: 6.35pt),
  ..records,
) <tbl:rounds>

== 增加行数并核对续表

把 `range(36)` 改为 `range(60)`，重新编译。每轮有六行，因此最后一行应当是第 10 轮、第 6 次采样。每张续页都应重复表号和五个列名，目录中的后续页码会自动更新。

如果表格没有正常分页，检查 `long-table` 外是否又套了 `figure` 或 `box`。移除外层容器，保留表格末尾的标签。

== 导出论文和两份表单

分别打开 `proposal.typ` 和 `midterm.typ`。前者填写 `rationale` 与 `plan`，后者填写 `progress`、`results` 和 `issues`。审批和签名栏留空。按需运行下列命令，每条命令会生成一个同名 PDF。

```
typst compile main.typ
typst compile proposal.typ
typst compile midterm.typ
```

若已安装 Python 3.11 或更高版本，运行 `python scripts/build.py` 可以一次生成三份 PDF，输出到 `build/`。提交前按附录中的清单再检查一遍。

// 4. 文后内容。书目路径相对于 main.typ，标题由 back-section 统一生成。
#back-section([参考文献])[
  #bibliography("assets/examples/references.yml", title: none, style: "gb-7714-2015-numeric")
]

#back-section([致　谢])[
  这里演示致谢页的段落格式。正式写作时，可以先说明获得了哪些具体帮助，再向提供帮助的人员或机构表达感谢。

  例如，感谢参与样稿试读的同学。他们在黑白打印稿上圈出了难以辨认的两条折线。根据这条意见，示例图为两组数据分别增加了圆点和方块。
]

#back-section([附录 A　排版复核清单])[
  本清单用于练习修改源文件。每次只改动一处，重新编译后，依次对照正文、目录和页眉。

  + *标题层级*　把一处三级标题改为二级标题，核对目录中对应条目的缩进和编号。
  + *图片引用*　在 @fig:samples 前增加一幅带图题的图片，检查第一章和第二章的引用是否同时更新。
  + *公式编号*　给不编号的计算过程换上英文标签，观察该行右侧新增的编号。
  + *跨页表格*　把 `range(36)` 改为 `range(60)`，检查各续页的表号和列名。
  + *前置页码*　把 `blank-pages` 改为 `false`，确认去掉空白页后，中英文摘要与目录仍按顺序编号。

  下表列出这份实例使用的几种引用写法。尖括号中的短名应与正文中的引用键完全相同。

  #align(center, three-line-table(
    columns: (1fr, 1.7fr, 1.7fr),
    header: ([对象], [标签], [引用]),
    [图片], [`<fig:samples>`], [`@fig:samples`],
    [表格], [`<tbl:samples>`], [`@tbl:samples`],
    [公式], [`<eq:mean>`], [`@eq:mean`],
  ))
]
