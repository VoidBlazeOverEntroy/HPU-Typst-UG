// 分页时，重复表头内的 context 会在每一页重新求值。
#let continuation = context {
  let tables = query(selector(figure.where(kind: table)).before(here()))
  if tables.len() > 0 {
    let item = tables.last()
    if here().page() > item.location().page() and item.numbering != none {
      [#block(inset: (bottom: 0.65em))[续表~#item.counter.display(item.numbering)] <hpu-continuation>]
    }
  }
}

#let ruled-table(
  columns, header, rows, continued: false,
  inset: (x: 8pt, y: 6pt), top-stroke: 1.5pt, header-stroke: 0.75pt,
  align: center + horizon,
) = {
  let count = if type(columns) == int { columns } else { columns.len() }
  assert(count > 0 and header.len() > 0, message: "A table needs columns and a header")
  let extra = if continued {
    (table.cell(colspan: count, inset: 0pt, align: center, continuation),)
  } else { () }

  table(
    columns: columns, inset: inset, stroke: none, align: align,
    table.header(
      ..extra,
      table.hline(stroke: top-stroke),
      ..header,
      table.hline(stroke: header-stroke),
    ),
    ..rows.flatten(),
    table.footer(table.hline(stroke: top-stroke)),
  )
}

// 短表返回原生 table，可放入 figure 中添加标题和标签。
#let three-line-table(columns: (), header: (), ..args) = ruled-table(
  columns, header, args.pos(), ..args.named(),
)

// 长表返回原生 figure，标签直接跟在函数调用后面。
#let long-table(columns: (), header: (), caption: none, ..args) = figure(
  kind: table, caption: caption,
  ruled-table(columns, header, args.pos(), continued: true, ..args.named()),
)
