#import "../styles/page.typ": front-page

#let outline-page(cfg, first: false) = front-page(cfg, "目　录", first: first, outlined: false)[
  #set par(first-line-indent: 0pt)
  #outline(title: none, indent: 1.5em, depth: cfg.outline-depth)
]
