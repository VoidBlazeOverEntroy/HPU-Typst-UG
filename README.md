# 河南理工大学本科毕业论文 Typst 模板

[![Typst](https://img.shields.io/badge/Typst-0.11.0+-239DAD?logo=typst)](https://typst.app/)
[![License](https://img.shields.io/badge/License-MIT-green)](./LICENSE)

基于 [Typst](https://typst.app/) 排版系统的**河南理工大学本科毕业论文**非官方模板。严格遵循学校论文格式要求（A4 纸张、宋体正文、黑体标题、三线表规范），提供从封面、中英文摘要、目录、正文到参考文献的完整论文排版方案。

Typst 是 LaTeX 的现代替代品——编译速度更快、语法更简洁、错误提示更友好。本模板封装了河南理工大学论文排版的各项规范细节，让你专注于内容写作，无需操心格式调整。

## 功能特性

- **自动编号**：章节、图表、公式按章节自动编号（如 "图 2-1"、"表 3-1"、"(4-1)"）
- **交叉引用**：使用 `@label` 语法引用图表公式，编号自动同步
- **三线表**：内置三线表排版函数，符合学术论文规范
- **页眉页脚**：奇数页显示章标题，偶数页显示学校名称
- **目录生成**：自动生成三级目录
- **中英文摘要**：支持中英文摘要页

## 文件结构

```
├── main.typ                    # 主文档入口
├── images/                     # 图片资源
│   ├── logo.png
│   ├── architecture.png
│   ├── layout.png
│   ├── speed.png
│   └── accuracy.png
├── assets/
│   └── 校徽.svg
└── utilities/
    ├── three-line-table.typ    # 三线表函数
    ├── heading.typ             # 标题样式参考（已内联到 main.typ）
    ├── pageandpagenum.typ      # 页面设置函数（已内联到 main.typ）
    └── pageheaderfooter.typ    # 页眉页脚函数（已内联到 main.typ）
```

## 使用方法

### 环境要求

- [Typst](https://typst.app/) ≥ 0.11.0

### 编译

```bash
typst compile main.typ
```

或使用 Typst CLI watch 模式实时预览：

```bash
typst watch main.typ
```

### 依赖包

模板自动安装以下依赖包（无需手动安装）：

| 包名 | 版本 | 用途 |
|------|------|------|
| `i-figured` | 0.2.4 | 图表公式章节顺序编号 |
| `zh-format` | 0.1.0 | 中文排版格式化 |

## 使用说明

### 添加新章节

```typst
= 章标题      // 一级标题（章）
== 节标题     // 二级标题（节）
=== 小节标题  // 三级标题（小节）
```

### 插入图片

```typst
#figure(
  align(center, image("images/example.png", width: 70%)),
  supplement: "图",
  caption: [图片说明],
) <fig:example>

引用：@fig:example
```

### 插入三线表

```typst
#import "utilities/three-line-table.typ": three-line-table

#figure(
  align(center,
    three-line-table(
      columns: (auto, auto, auto),
      header: ([列1], [列2], [列3]),
      [数据1], [数据2], [数据3],
    )
  ),
  supplement: "表",
  caption: [表格说明],
) <tbl:example>

引用：@tbl:example
```

### 插入公式

```typst
// 编号公式
$ x = (-b plus.minus sqrt(b^2 - 4 a c)) / (2 a) $ <quadratic>
引用：@eqt:quadratic

// 不编号公式
$ A = mat(1, 2; 3, 4) $ <->
```

### 引用规则

| 类型 | 标签前缀 | 引用语法 | 示例 |
|------|----------|----------|------|
| 图片 | `fig:` | `@fig:label` | `@fig:architecture` |
| 表格 | `tbl:` | `@tbl:label` | `@tbl:compare` |
| 公式 | `eqt:` | `@eqt:label` | `@eqt:quadratic` |

> **注意**：公式标签不要加 `eqt:` 前缀（如 `<quadratic>` 而非 `<eqt:quadratic>`），`i-figured` 会自动添加前缀。

### 不编号的公式

使用 `<->` 标签标记不编号的公式：

```typst
$ A = mat(delim: "[", 1, 2, 3; 4, 5, 6; 7, 8, 9) $ <->
```

## 页面设置

| 参数 | 值 |
|------|-----|
| 纸张 | A4 |
| 上边距 | 2.54cm |
| 下边距 | 2.54cm |
| 左边距 | 3.17cm |
| 右边距 | 3.17cm |
| 正文字体 | 宋体（SimSun）12pt |
| 标题字体 | 黑体（SimHei） |
| 英文字体 | Times New Roman |

## 许可证

MIT License
