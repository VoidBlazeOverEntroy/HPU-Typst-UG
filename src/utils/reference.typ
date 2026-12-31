// 图题和公式在排版位置取章号。交叉引用必须在目标位置取章号。
#let chapter-number(pattern, n) = context {
  numbering(pattern, counter(heading).get().first(), n)
}

#let chapter-ref(cfg, it) = {
  let item = it.element
  if item == none or it.form != "normal" { return it }
  let equation = item.func() == math.equation
  if not equation and item.func() != figure { return it }
  let pattern = if equation { cfg.equation-numbering } else { cfg.figure-numbering }
  // 显式覆盖了编号的对象保留 Typst 自己的引用逻辑。
  if item.numbering != chapter-number.with(pattern) { return it }

  let loc = item.location()
  let series = if equation { counter(math.equation) } else { item.counter }
  let number = numbering(pattern, counter(heading).at(loc).first(), series.at(loc).first())
  let prefix = if it.supplement == auto {
    item.supplement
  } else if type(it.supplement) == function {
    (it.supplement)(item)
  } else {
    it.supplement
  }
  link(loc, if prefix == none or prefix == [] { number } else { [#prefix~#number] })
}
