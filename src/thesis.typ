#import "../config/defaults.typ": resolve-style, resolve-meta
#import "pages/cover.typ": cover-page
#import "pages/abstract.typ": abstract-page
#import "pages/outline.typ": outline-page
#import "styles/page.typ": blank-page, body-pages
#import "styles/paragraph.typ": paragraph-style
#import "styles/heading.typ": heading-style

#import "styles/figure.typ": figure-style
#import "styles/equation.typ": equation-style
#import "utils/reference.typ": chapter-ref

#let thesis(
  meta, style: (:),
  abstract: none, keywords: (),
  abstract-en: none, keywords-en: (),
  body,
) = {
  let cfg = resolve-style(style)
  let info = resolve-meta(meta)
  set document(title: info.title, date: none)
  set page(paper: cfg.paper, margin: cfg.margin)
  show: paragraph-style.with(cfg)
  show: heading-style.with(cfg)

  cover-page(cfg, info)
  blank-page(cfg)
  if abstract != none {
    abstract-page(cfg, "zh", first: true, keywords: keywords, abstract)
  }
  if abstract-en != none {
    abstract-page(cfg, "en", first: abstract == none, title: info.title-en, keywords: keywords-en, abstract-en)
  }
  outline-page(cfg, first: abstract == none and abstract-en == none)
  show: figure-style.with(cfg)
  show: equation-style.with(cfg)
  show ref: chapter-ref.with(cfg)
  body-pages(cfg, body)
}

// 后置部分使用无编号的一级标题，保留目录项和页眉。
#let back-section(title, body) = {
  heading(level: 1, numbering: none, title)
  body
}
