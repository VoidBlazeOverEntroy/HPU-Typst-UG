#let page-footer(cfg, pattern) = context {
  set text(font: cfg.body-font, size: cfg.footer-size)
  set par(first-line-indent: 0pt)
  align(center, counter(page).display(pattern))
}
