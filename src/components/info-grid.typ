// 统一列宽和底线。长专业名称和长题目允许在同一栏内换行。
#let ruled-field(value) = block(
  width: 100%, stroke: (bottom: 0.5pt), inset: (x: 0.45em, bottom: 0.42em),
)[
  #set par(leading: 0.32em, spacing: 0pt, first-line-indent: 0pt)
  #align(center, if value == "" { [　] } else { value })
]

#let info-grid(cfg, meta) = {
  set text(size: cfg.cover-field-size)
  let fields = (
    ("学 院 名 称", meta.college),
    ("专 业 名 称", meta.major),
    ("年 级 班 级", meta.class-name),
    ("学 生 姓 名", meta.author),
    ("指 导 教 师", meta.advisor),
  )
  grid(
    columns: (auto, 1fr), column-gutter: 1em, row-gutter: 0.85em,
    align: (right + horizon, center + horizon),
    ..fields.map(pair => (pair.first(), ruled-field(pair.last()))).flatten(),
  )
}
