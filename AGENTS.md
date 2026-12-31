# HPU-Typst-UG 维护规范

## 版本管理

- 每次向 GitHub 主分支交付一批修改时，同步发布一个新版本。开发过程中的本地提交可以合并为一次发布。
- 以 typst.toml 中的 version 为准。文档更新和修复递增补丁号，新增兼容功能递增次版本号，不兼容变更递增主版本号。升级高位后低位归零。
- 在同级目录 vX.Y.Z 中准备新版本，确保新目录具有完整 Git 历史、正确的 origin 和最新 main。可用 git clone 创建独立工作副本。旧目录保留对应标签的内容，禁止覆盖旧标签、旧发布包或改写远端历史。
- scripts/release.py --next 仅生成文件副本，不含 Git 历史。不要在副本内重新初始化无关仓库。
- 同步更新 typst.toml、README.md 和 CHANGELOG.md。日志使用独立的二级版本标题，下面写实际发布日期、变更和兼容性说明。

## 内容与检查

- 源码标识符与路径使用英文，中文用于教程、正文和注释。三个入口共用 info.typ，只使用虚构示例。禁止提交真实论文、个人信息、密钥和本机绝对路径。
- 检查 git diff 和 scripts/release-files.txt。逐项审阅示例和资源后再更新对应校验值，文本按 LF 换行计算。不要对未审阅的工作目录批量打包。
- 执行 python scripts/build.py 和 python -B -m unittest discover -s tests -v。核对三份 PDF 的版面、页码、引用、续表和表单。
- 执行 python scripts/release.py，检查 dist/hpu-thesis-vX.Y.Z.zip。解压到独立目录后重新编译并验证三份 PDF。

## 发布

- 核对远端仓库、分支、已有版本和本次提交范围。在获准推送和发布的任务中，将版本提交与带注释的 vX.Y.Z 标签一起推送，确认远端 main 和新标签指向同一提交。
- 在 GitHub Releases 用同名标签创建发行版，写明更新内容，上传已验证的 ZIP。核对下载链接、文件大小和 SHA-256。源码仓库不提交 build 和 dist 产物。
- 汇报版本号、提交、测试、发行版链接和未完成事项。若发布中断，先核对已完成的步骤，再继续同一版本。
