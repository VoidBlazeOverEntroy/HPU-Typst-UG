#import "../utils/reference.typ": chapter-number

#let figure-style(cfg, body) = {
  set figure(numbering: chapter-number.with(cfg.figure-numbering))
  set figure.caption(separator: "　", position: cfg.figure-caption-position)
  show figure.where(kind: table): set figure.caption(position: cfg.table-caption-position)
  show figure.where(kind: table): set block(breakable: true)
  show figure.caption: set text(size: cfg.caption-size)
  show <hpu-continuation>: set text(size: cfg.caption-size)
  show figure.caption: set par(leading: 0.65em, first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt, leading: 0.5em)
  body
}
