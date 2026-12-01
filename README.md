# linux-reproducible-builds

在两个独立路径运行同一构建，记录产物 SHA-256 并逐字节比较。

在可信源码上运行 `./run.sh SOURCE dist/program make all`。返回 0 表示两份指定文件字节相同。本测试覆盖路径扰动，宿主、工具链和环境版本取自同一 runner。

## 验证

使用 Ubuntu 24.04。运行 `./test.sh` 执行与 PR 相同的验收。查看 Actions 工件 evidence 获取本次日志、摘要或原始测量结果。

项目原创脚本采用 MIT 许可证。外部软件及被处理的文件保留其上游许可证。

PR 作业另外检出固定 linux-package-builder 提交，用同一暂存树在两个绝对路径生成并比较完整 .deb。
