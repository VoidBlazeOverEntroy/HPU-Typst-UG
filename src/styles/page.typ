#import "../components/header.typ": running-head, body-head
#import "../components/footer.typ": page-footer

// 空白页保留物理页，抵消自动增加的逻辑页码。
#let blank-page(cfg) = {
  if cfg.blank-pages {
    page(header: none, footer: none, numbering: none)[
      #counter(page).update(n => n - 1)
    ]
  }
}

#let front-page(cfg, title, first: false, outlined: true, body) = {
  page(
    numbering: cfg.front-numbering,
    header: running-head(cfg, title),
    footer: page-footer(cfg, cfg.front-numbering),
  )[
    #if first { counter(page).update(1) }
    #heading(level: 1, numbering: none, outlined: outlined, title)
    #body
  ]
  blank-page(cfg)
}

#let body-pages(cfg, body) = {
  set page(
    numbering: cfg.body-numbering,
    header: body-head(cfg),
    footer: page-footer(cfg, cfg.body-numbering),
  )
  counter(page).update(1)
  [#metadata(none) <hpu-body-start>]
  show heading.where(level: 1): it => {
    if cfg.chapter-break { pagebreak(weak: true) }
    if it.numbering != none {
      for kind in (image, table, raw) {
        counter(figure.where(kind: kind)).update(0)
      }
      counter(math.equation).update(0)
    }
    it
  }
  body
}
