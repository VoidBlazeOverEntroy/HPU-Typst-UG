#import "../../config/defaults.typ": resolve-style
#import "common.typ": form, field, approval

#let source-options = (
  research: "科研课题", practice: "社会生产实际", teaching: "教学实践（含实验）", other: "其它",
)
#let outcome-options = (
  design: "毕业设计", thesis: "毕业论文", hardware: "硬件", software: "软件", drawings: "图纸",
)

#let choices(selected, options) = table.cell(colspan: 5, align: left + horizon)[
  #set text(size: 13pt)
  #assert(type(selected) == array, message: "Use an array of option names")
  #for value in selected {
    assert(value in options, message: "Unknown form option: " + value)
  }
  #for (key, label) in options {
    if key in selected {
      box(width: 1em, height: 0.82em, baseline: 0.12em, {
        place(top + left, dx: 0.09em, square(size: 0.82em, stroke: 0.055em))
        place(top + left, polygon(
          fill: black, stroke: none,
          (0.2em, 0.41em), (0.27em, 0.34em), (0.43em, 0.52em),
          (0.73em, 0.16em), (0.8em, 0.23em), (0.43em, 0.66em),
        ))
      })
    } else { [□] }
    label
    h(6pt, weak: true)
  }
]

#let proposal(meta, sources: (), outcomes: (), rationale: [], plan: [], style: (:)) = {
  let cfg = resolve-style(style)
  let section = field.with(indent: true, leading: cfg.proposal-leading)
  form(cfg, meta, "开题报告", cfg.proposal-title-gap,
    choices: (
      [题目来源], choices(sources, source-options),
      [预期成果], choices(outcomes, outcome-options),
    ),
    section([一、选题依据、目的意义、主要参考文献], 241pt, rationale),
    section([二、毕业设计（论文）研究内容、进度安排、特色或创新点], 175pt, plan),
    approval[
      #h(2em)*三、审批意见* \
      可行性：□是 □否　　任务量大小：□较大 □适中 □偏小 \
      是否同意开题：□是 □否
    ],
  )
}
