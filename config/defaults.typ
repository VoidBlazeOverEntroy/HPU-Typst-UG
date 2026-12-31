#import "fonts.typ": fonts
#import "layout.typ": layout-defaults
#import "numbering.typ": numbering-defaults

#let defaults = fonts + layout-defaults + numbering-defaults + (
  school-name: "河南理工大学",
  thesis-type: "本科毕业设计（论文）",
  wordmark: auto,
)

// 对拼错的字段尽早报错，避免在整篇文档中静默使用默认样式。
#let resolve-style(style) = {
  for key in style.keys() {
    assert(key in defaults, message: "Unknown style key: " + key)
  }
  defaults + style
}

#let resolve-meta(meta) = {
  let fields = (
    title: "", title-en: "", author: "", student-id: "",
    college: "", major: "", class-name: "", advisor: "", date: "",
  )
  for key in meta.keys() {
    assert(key in fields, message: "Unknown metadata key: " + key)
  }
  assert("title" in meta and type(meta.title) == str, message: "meta.title must be a string")
  fields + meta
}
