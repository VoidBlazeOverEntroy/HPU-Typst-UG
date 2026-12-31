# 河南理工大学本科毕业设计（论文）Typst 模板

HPU-Typst-UG 是河南理工大学本科毕业设计（论文）的非官方 Typst 模板。当前版本为 [v1.0.1](https://github.com/VoidBlazeOverEntroy/HPU-Typst-UG/releases/tag/v1.0.1)。下载发行版 ZIP 后，打开 `build/main.pdf` 即可阅读教程。先在 [info.typ](info.typ) 统一填写基本信息。三个入口可独立编译。

| 文档 | 入口 | 一键构建后的文件 |
| --- | --- | --- |
| 毕业论文 | [main.typ](main.typ) | `build/main.pdf` |
| 开题报告 | [proposal.typ](proposal.typ) | `build/proposal.pdf` |
| 中期检查 | [midterm.typ](midterm.typ) | `build/midterm.pdf` |

论文实例包含封面、双语摘要、目录、图表、公式、引用、参考文献、致谢和附录。示例中的人物字段、数据与书目均为虚构。

## 快速开始

在项目根目录运行以下命令。已在 Windows 上用 Typst 0.15.1 验证，默认字体为宋体、黑体、Times New Roman 和 Consolas。依赖随模板提供。

```powershell
typst compile main.typ
typst compile proposal.typ
typst compile midterm.typ
```

每条命令在当前目录生成同名 PDF。连续预览可用 `typst watch main.typ`。要一次更新 `build/` 中的三份 PDF，使用 `python scripts/build.py`，需要 Python 3.11 或更高版本。

1. 建议保留一份原始模板，在单独的工作副本中修改 `main.typ`。
2. 修改 `info.typ` 的 `meta` 中引号里的字段值。保留英文变量名、参数名和键名。
3. 在 `thesis.with` 中替换中英文摘要和关键词。连续阅读时可设置 `blank-pages: false`。
4. 从第一个 `=` 开始替换正文。图、表和公式可参考第 2 章，跨页表可参考第 3 章。
5. 换掉 [示例书目](assets/examples/references.yml) 和正文引文，完成后复核 PDF。

## 按需求查找

| 需求 | 位置 |
| --- | --- |
| 查看公共接口与写作示例 | [使用指南](docs/usage.md) · [lib.typ](lib.typ) |
| 修改字体、间距、页码及图题位置 | [配置说明](docs/configuration.md) |
| 单独生成开题报告或中期检查 | [表单调用示例](docs/usage.md#独立表单) |
| 运行回归测试、生成压缩包、建立新版本目录 | [开发与发布](docs/development.md) |
| 查看版本变化 | [更新日志](CHANGELOG.md) |

本项目提供排版示例，正式提交前请按所在学院的最新要求核对样式。代码沿用 [MIT 许可](LICENSE)，本地依赖保留[原许可](vendor/cuti-0.4.0/LICENSE)。校名与校徽图形仅作为校方标识使用，代码许可不涵盖这些标识。
