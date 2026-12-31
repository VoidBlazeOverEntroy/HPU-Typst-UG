#import "../../vendor/cuti-0.4.0/lib.typ": show-cn-fakebold

#let paragraph-style(cfg, body) = {
  set text(font: cfg.body-font, size: cfg.body-size, lang: "zh", region: "CN")
  set par(
    first-line-indent: (amount: cfg.indent, all: true),
    leading: cfg.leading, spacing: cfg.paragraph-spacing, justify: true,
  )
  show raw: set text(font: cfg.mono-font, size: 0.9em)
  show: show-cn-fakebold
  body
}
