#let running-head(cfg, title) = {
  set text(font: cfg.body-font, size: cfg.header-size)
  set par(first-line-indent: 0pt, leading: 0.3em)
  align(center, title)
  v(0.5em)
  line(length: 100%, stroke: cfg.header-stroke)
}

// 按实际页面定位本页所属的章，按显示页码判断奇偶。
#let body-head(cfg) = context {
  // 首屏页眉可能先于页码重置求值，单独锚定正文起始页。
  let current = here().page()
  let starts = query(<hpu-body-start>)
  let first = if starts.len() > 0 { starts.first().location().page() } else { current }
  let index = if first == current { 1 } else { counter(page).get().first() }
  if calc.even(index) {
    running-head(cfg, [#cfg.school-name #cfg.thesis-type])
  } else {
    let headings = query(heading.where(level: 1)).filter(h => {
      let position = h.location().page()
      position >= first and position <= current
    })
    let title = if headings.len() > 0 { headings.last().body } else { cfg.thesis-type }
    running-head(cfg, title)
  }
}
