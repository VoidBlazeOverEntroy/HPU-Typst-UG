// 标题样式参考文件
// 注意：Typst 中 #import "file.typ" as alias 不会执行 #show 规则
// 样式需要直接写在 main.typ 中

// 一级标题：小三黑体，2倍行距，居中
// #show heading.where(level: 1): it => {
//   set text(font: "SimHei", size: 15pt)
//   set par(leading: 2em, first-line-indent: 0em)
//   align(center, block(it))
// }

// 二级标题：四号宋体加粗，1.5倍行距
// #show heading.where(level: 2): it => {
//   set text(font: "SimSun", size: 14pt, weight: "bold")
//   set par(leading: 1.5em)
//   it
// }

// 三级标题：小四宋体，1.3倍行距
// #show heading.where(level: 3): it => {
//   set text(font: "SimSun", size: 12pt)
//   set par(leading: 1.3em)
//   it
// }
