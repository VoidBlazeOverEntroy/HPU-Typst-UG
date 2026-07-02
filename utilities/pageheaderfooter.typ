// 页眉页脚样式
// 字体：宋体小五号（9pt）居中，页眉线为单横线

// 通用页眉：居中显示标题 + 单横线（包装函数，供 #show 使用）
#let make-header(title, body) = {
  set page(
    header: context {
      set text(font: ("Times New Roman", "SimSun"), size: 9pt)
      align(center, title)
      v(0.5em)
      line(length: 100%, stroke: 0.5pt)
    },
  )
  body
}

// 正文页眉：奇数页显示章标题，偶数页显示学校名（包装函数，供 #show 使用）
#let make-body-header(body) = {
  set page(
    header: context {
      let abs-page = here().position().page
      let h1s = query(heading)
      let title = none
      for h in h1s {
        if h.level == 1 and h.location().position().page <= abs-page {
          title = h.body
        }
      }
      if title == none { title = [无标题] }

      let display-page = counter(page).get().first()

      set text(font: ("Times New Roman", "SimSun"), size: 9pt)
      if calc.odd(display-page) {
        align(center, title)
      } else {
        align(center, [河南理工大学本科毕业设计（论文）])
      }
      v(0.5em)
      line(length: 100%, stroke: 0.5pt)
    },
  )
  body
}
