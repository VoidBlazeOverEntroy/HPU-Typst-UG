#import "../../vendor/cuti-0.4.0/lib.typ": show-fakebold
#import "../../config/defaults.typ": resolve-meta

// 留白用于纸面审批，绝不自动代填签名。
#let signature = [
  #v(9pt)
  #align(right)[指导教师签名：#h(9em)]
  #v(16pt)
  #align(right)[年　　月　　日　]
]

#let field(title, min-height, leading: 9pt, indent: false, body) = table.cell(
  colspan: 6, breakable: true, align: left + top, inset: (x: 5.4pt, y: 7pt),
)[
  #let content = [
    #set par(leading: leading, spacing: leading, justify: true)
    #block(sticky: true, below: 9pt)[#if indent { h(2em) }#strong(title)]
    #set text(size: 12pt)
    #set par(first-line-indent: (amount: 2em, all: true))
    #show heading: it => block(sticky: true, above: leading, below: leading)[
      #set text(size: 12pt)
      #h(2em)#strong(it.body)
    ]
    #body
  ]
  #layout(area => {
    let minimum = min-height - 14pt
    let short = measure(content, width: area.width).height < minimum
    block(width: 100%, height: if short { minimum } else { auto }, breakable: true, content)
  })
]

#let approval(body) = table.cell(
  colspan: 6, align: left + top, breakable: false,
)[
  #body
  #signature
]

#let major-field(info) = layout(area => {
  let parts = (info.major, info.class-name).filter(s => s != "")
  for size in (14pt, 13pt, 12pt, 11pt, 10.5pt) {
    let single = text(size: size, parts.join(" "))
    let cell = if measure(single).width <= area.width {
      single
    } else {
      text(size: size, parts.join(linebreak()))
    }
    if measure(cell, width: area.width).height <= 2 * size + 6pt or size == 10.5pt {
      return cell
    }
  }
})

#let form(cfg, meta, name, gap, choices: (), ..sections) = {
  let info = resolve-meta(meta)
  let is-proposal = choices.len() > 0
  set document(title: name, date: none)
  set page(paper: cfg.paper, margin: cfg.form-margin)
  show: show-fakebold
  set text(font: cfg.form-font, lang: "zh", size: 14pt)
  set par(leading: 6pt, first-line-indent: 0pt)
  align(center, text(size: 18pt)[#cfg.school-name#cfg.thesis-type#name])
  if gap != auto { v(gap) }

  layout(area => {
    let width = calc.min(area.width, if is-proposal { 451.25pt } else { 454.75pt })
    let first = if is-proposal { 73.8pt } else { 67.2pt }
    let author = calc.min(calc.max(measure(info.author).width + 12pt, 44pt), 70pt)
    let id = calc.min(calc.max(measure(info.student-id).width + 10pt, 76pt), 116pt)
    let major = width - first - author - 66pt - 40pt - id
    align(center, table(
      columns: (first, author, 66pt, major, 40pt, id),
      stroke: 0.5pt, align: center + horizon,
      inset: (x: 4pt, y: if is-proposal { 7.9pt } else { 10.9pt }),
      [题目名称], table.cell(colspan: 5, info.title),
      ..choices,
      [学生姓名], info.author, [专业班级], major-field(info), [学号], info.student-id,
      ..sections.pos(),
    ))
  })
}
