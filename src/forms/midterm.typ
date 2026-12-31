#import "../../config/defaults.typ": resolve-style
#import "common.typ": form, field, approval

#let midterm(meta, progress: [], results: [], issues: [], style: (:)) = {
  let cfg = resolve-style(style)
  let section = field.with(leading: cfg.midterm-leading)
  form(cfg, meta, "中期检查表", cfg.midterm-title-gap,
    section([一、进度情况（查阅中外文文献资料、综合运用知识、研究方案设计、研究方法和手段运用等）说明], 132pt, progress),
    section([二、阶段性成果], 110pt, results),
    section([三、存在的主要问题及解决方法], 175pt, issues),
    approval[
      *四、指导教师对学生在毕业设计（论文）中的纪律及毕业设计（论文）任务的完成进展等方面的评语*
      #v(36pt)
    ],
  )
}
