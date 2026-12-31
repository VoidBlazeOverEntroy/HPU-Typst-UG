// 本文件是一份可以直接编译的实例。题目、人物字段、样本和书目均为演示内容。
// 运行 typst compile main.typ 或 python scripts/build.py。
#import "lib.typ": thesis, three-line-table, long-table, back-section

// 1. 封面与两份表单共用 info.typ。
#import "info.typ": meta

// 2. 摘要、关键词与文档选项。屏幕阅读时可将 blank-pages 改为 false。
#show: thesis.with(
  meta,
  style: (blank-pages: true),
  abstract: [
    同一组数字写进段落、画成折线图或排成表格，读者能从中看出什么？本例用两组各六个数值，演示如何在本科毕业论文中组织图、表、公式与正文。图中的圆点和方块分别标记两组样本。读者可以从图中找到峰值，再查表确认原始数值，最后用算术平均值复核计算结果。

    为了展示表格跨页后的阅读方式，文中把首轮数据按固定规则扩展到六轮。续页重复列名和表号，便于单独阅读。正文还给出了跨章引用、文献标注和附录的写法。全部数值均为构造的教学样本，仅用来说明排版方法。
  ],
  keywords: ("论文排版", "折线图", "三线表", "交叉引用"),
  abstract-en: [
    A line chart, a table and an equation offer three ways to read the same set of numbers.
    This example follows two series of six observations. Readers can locate a peak on the
    chart, check its value in the table and calculate the mean from the original entries.
    Circles and squares distinguish the series even in a monochrome printout.

    To illustrate a table that spans two pages, a fixed rule extends the first six pairs
    of values to six rounds. The next page repeats the table number and column headings.
    Cross-references connect the discussion to the chart, the data and the equations.
    All values and bibliography entries are fictional and serve only as examples.
  ],
  keywords-en: ("thesis layout", "line chart", "table design", "cross-reference"),
)

// 3. 正文。一级标题自动另起一页，二、三级标题会进入目录。
= 示例说明

== 从一个问题开始

两条折线中，哪一条最先达到最高点？如果只给出十二个数字，读者需要逐一比较。如果只给出一张图，读者又很难准确抄下每一个值。把图和表排在一起，就能先看变化，再读数值。

本例把这个问题分成三个步骤。每一步都能在下一章找到对应的图表或公式。读者可以直接点击文中的编号，在说明和原始数据之间来回核对。

+ 看 @fig:samples，找到实线和虚线各自的峰值位置。
+ 查 @tbl:samples，比较同一个位置上两组样本的差异。
+ 用 @eq:mean 计算两组的平均值，检查表中的汇总结果。

== 样本与记号

=== 横轴与纵轴

横轴 $i$ 是每轮中的采样序号，取值从 1 到 6。纵轴 $x$ 表示该次采样的数值。所有数值均无量纲。两组样本共享同一条横轴，因此可以沿竖直方向读出同一序号下的两个值。

=== 图例与线型

- A 组使用实线和空心圆点。折线的最高点对应这一组的最大值。
- B 组使用虚线和实心方块。即使黑白打印，也能通过形状辨认组别。

== 如何使用本例

在 `main.typ` 中，等号的数量决定标题层级。把光标放在本节标题前，可以看到两个等号。修改标题后重新编译，目录和页眉会随之更新。图、表和公式的标签采用英文短名，移动段落时应把标签和对应对象一起移动。

本例还用两条虚构书目演示引文的位置。图表的排版练习见 @sample-guide，记录表的编排练习见 @sample-record。替换为自己的资料时，同步更新书目文件和引文键。

= 图表与计算

== 用折线图寻找峰值

@fig:samples 中的两条折线都在第 4 个位置达到各自的最高点。随后，两组数值都连续下降。仅看两个峰值的位置，无法判断两组的平均值相差多少。

// 图题在图下方。标签放在 figure 调用之后。
#figure(
  image("assets/examples/samples.svg", width: 84%, alt: "两组样本均在第四次采样达到峰值，A 组为 10，B 组为 8。"),
  caption: [首轮两组样本的变化],
) <fig:samples>

== 用三线表核对读数

@tbl:samples 按图中的采样顺序列出读数。第 3 次采样时，B 组比 A 组高 1。第 4 次采样时，A 组比 B 组高 2。两次采样之间，图中的折线出现交叉。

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

== 用公式复核均值

设每组含 $n$ 个样本，第 $i$ 个值为 $x_i$。算术平均值按 @eq:mean 计算。

$ overline(x) = 1/n sum_(i=1)^n x_i $ <eq:mean>

// <-> 让这一行计算不参与公式编号。
$ overline(x)_A = (4 + 7 + 6 + 10 + 8 + 7) / 6 = 7 $ <->

B 组各项之和为 36，除以 6 得到均值 6。因此，A 组的平均值比 B 组高 1。

= 跨页记录与复核

== 从首轮读数生成记录

以 @tbl:samples 的两行读数为起点，每轮增加 1，依次写出六轮记录。设 $r$ 为轮次，$i$ 为该轮的采样序号。对 A、B 两组分别使用相同的规则。

$ x_(r,i) = x_(1,i) + (r - 1) $ <eq:round>

例如，首轮第 4 个位置的两个值分别为 10 和 8。代入 @eq:round，可得第 6 轮同一位置的两个值为 15 和 13。@tbl:rounds 最后一列记录 A 组减去 B 组的差值。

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

== 逐列复核

选取采样序号为 4 的六行，沿 A 组一列阅读，读数从 10 依次增加到 15。B 组对应的读数从 8 增加到 13。两列在每一轮增加的数值相等，所以这六行的最后一列始终为 2。

再按 @eq:mean 求出最后一轮的平均值。A 组为 12，B 组为 11。两组平均值之差仍然是 1，与首轮的计算结果一致。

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
