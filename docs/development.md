# 开发、测试与本地发布

## 代码边界

- `lib.typ` 导出 `thesis`、`back-section`、`three-line-table`、`long-table`、`proposal` 和 `midterm`。三个实例从 `info.typ` 导入 `meta`。
- `src/thesis.typ` 组合页面。`src/pages/` 生成前置页，`src/components/` 管理公共部件，`src/styles/` 设置排版规则。
- `src/utils/` 按目标位置计算交叉引用，处理表线和续表。`src/forms/` 接收传入的数据，独立生成两种表单。
- `config/` 只存模板参数。`vendor/cuti-0.4.0/` 提供中文加粗。其余编号、计数、交叉引用及书目功能均使用 Typst 原生接口。

变量、参数、函数、路径和标签使用英文。保持库代码单向依赖，禁止模板反向导入用户文档。新增公开选项时，请更新配置说明和测试。

## 构建与测试

构建和打包脚本使用 Python 3.11 及以上版本的标准库，并调用系统中的 Typst。PDF 测试另需 PyMuPDF。所有命令都在项目根目录运行。

```powershell
python scripts/build.py
python -m pip install pymupdf
python -B -m unittest discover -s tests -v
```

`build.py` 在临时目录编译全部三个入口成功后才替换 `build/` 里的三份 PDF。测试通过标准输入编译临时数据，不生成额外的论文入口。测试覆盖了前置页码、空白页、跨章引用、续表、表单跨页和发布边界。发布前仍需查看 PDF，特别是封面长字段、表格横线、目录跳转和页眉。

## 生成本地压缩包

在未写入个人内容的模板目录中运行 `python scripts/release.py`。脚本从 `typst.toml` 读取版本，把 [清单](../scripts/release-files.txt) 中的文件写到临时目录，再编译示例、核对压缩包并输出 `dist/hpu-thesis-vX.Y.Z.zip`。解压后顶层是 `vX.Y.Z/`。预览来自本次编译，工作目录里的旧 PDF、临时文件和未列出的资源不会进入压缩包。

清单对三个入口、`info.typ` 和 `assets/` 文件核对 SHA-256，文本统一按 LF 换行。修改这些文件不会影响普通编译，打包前需要维护者重新审阅。确认内容适合公开后，再逐项更新清单中对应的值。以下命令只读取一个示例文件。

```powershell
python -c "from pathlib import Path; import hashlib; print(hashlib.sha256(Path('main.typ').read_bytes().replace(b'\r\n', b'\n')).hexdigest())"
```

二进制图片应直接对原始字节计算。清单机制用于降低误打包风险，不能判断文档中的信息是否适合公开。请同时检查清单内的源码、测试和说明文件。脚本不会上传文件，也不会覆盖已存在的同名压缩包。

## 建立新版本

当前版本以 `typst.toml` 的三段数字为准。补丁、功能和不兼容变更分别递增末位、中位和首位。以下命令示范如何从 v1.0.1 准备下一个补丁版。

```powershell
python scripts/release.py --next 1.0.2
```

脚本在当前版本目录的上一级新建 `v1.0.2/`，写入审阅过的模板文件，更新副本的版本号和日志标题，重新编译预览。已有目录与较低或相同的版本号会被拒绝。进入新目录完成修改和日志记录，再运行测试与打包命令。此操作不会修改当前版本。
