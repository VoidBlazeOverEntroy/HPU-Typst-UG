#import "../utils/reference.typ": chapter-number

#let equation-style(cfg, body) = {
  set math.equation(numbering: chapter-number.with(cfg.equation-numbering), supplement: [式])
  // 只有标记为 <-> 的独立公式跳过自动编号。
  show <->: set math.equation(numbering: none)
  body
}
