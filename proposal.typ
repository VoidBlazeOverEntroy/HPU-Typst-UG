// 开题报告实例。选项键见 docs/usage.md，签名和审批栏留空。
#import "lib.typ": proposal
#import "info.typ": meta

#proposal(
  meta,
  // 题目来源（支持多选）
  // research  科研课题
  // practice  社会生产实际
  // teaching  教学实践（含实验）
  // other     其它
  sources: ("teaching",),


  // 预期成果（支持多选）
  // design    毕业设计
  // thesis    毕业论文
  // hardware  硬件
  // software  软件
  // drawings  图纸
  outcomes: ("thesis",),
  rationale: [
    本例拟用两组虚构的采样数据，演示如何把图、表和计算过程放在同一份文档中。读者可以先从折线图辨认峰值，再用表格核对读数。

    参考资料示例：《图表编排练习册》（虚构示例）。
  ],
  plan: [
    第一阶段整理样本和图例，第二阶段编排三线表与均值公式，第三阶段检查跨页表头、目录页码和交叉引用。

    在黑白打印稿中，用线型和标记形状区分两组样本。
  ],
)
