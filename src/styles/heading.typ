#let heading-style(cfg, body) = {
  set heading(numbering: cfg.heading-numbering)
  show heading: set par(first-line-indent: 0pt, justify: false)
  show heading.where(level: 1): set text(font: cfg.heading-font, size: cfg.chapter-size)
  show heading.where(level: 1): set align(center)
  show heading.where(level: 1): set block(above: 0pt, below: 1.6em)
  show heading.where(level: 2): set text(font: cfg.body-font, size: cfg.section-size)
  show heading.where(level: 2): set block(above: 1.25em, below: 0.9em)
  show heading.where(level: 3): set text(font: cfg.body-font, size: cfg.subsection-size)
  show heading.where(level: 3): set block(above: 1.1em, below: 0.75em)
  body
}
