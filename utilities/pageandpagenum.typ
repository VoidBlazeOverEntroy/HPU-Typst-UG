// 页面设置：A4，页边距上下2.54cm，左右3.17cm
#let page-settings(body) = {
  set page(
    paper: "a4",
    margin: (top: 2.54cm, bottom: 2.54cm, left: 3.17cm, right: 3.17cm),
  )
  body
}

// 封面页：无页眉页脚，无页码
#let cover-page(body) = {
  set page(header: none, footer: none)
  body
}

// 前置页（摘要、目录等）：罗马数字页码 + 页眉
#let front-matter-page(h, body) = {
  set page(numbering: "I", header: h)
  body
}

// 正文页：阿拉伯数字页码 + 页眉
#let body-matter-page(h, body) = {
  set page(numbering: "1", header: h)
  body
}
