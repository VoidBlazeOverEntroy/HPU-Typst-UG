#import "../components/info-grid.typ": info-grid, ruled-field

#let cover-page(cfg, meta) = page(header: none, footer: none, numbering: none)[
  #set par(first-line-indent: 0pt, spacing: 0pt)
  #set align(center)
  #v(1fr)
  #if cfg.wordmark == auto and cfg.school-name == "河南理工大学" {
    image("../../assets/logo/wordmark.png", width: 7cm, alt: cfg.school-name)
  } else if cfg.wordmark in (auto, none) {
    text(font: cfg.heading-font, size: 24pt, cfg.school-name)
  } else {
    cfg.wordmark
  }
  #v(0.9cm)
  #scale(x: 78%, y: 110%, reflow: true)[
    #text(size: cfg.cover-type-size, weight: "bold", font: cfg.heading-font, tracking: 3pt, cfg.thesis-type)
  ]
  #v(1.15fr)
  #block(width: 95%)[
    #set text(size: cfg.cover-title-size)
    #ruled-field(meta.title)
  ]
  #v(1.45fr)
  #block(width: 85%)[#info-grid(cfg, meta)]
  #v(1.3fr)
  #text(size: cfg.cover-field-size, meta.date)
  #v(0.85fr)
]
