# AI 开发工作流 Skills

[English](README.en.md)

一套可跨项目复用、面向 AI 协同开发的插件化工作流 Skills。它把产品范围、模块边界与接口契约、并行实现、分层验证和文档治理串成一条可裁剪的交付路径。

## Skills

| Skill | 版本 | 职责 |
|---|---:|---|
| [dev-workflow](dev-workflow/SKILL.md) | 1.1.0 | 产品范围、需求细化、任务总清单与分工索引、Draft/Beta 契约优先、并行交付和文档生命周期 |
| [dev-design-guardrails](dev-design-guardrails/SKILL.md) | 1.0.1 | 模块职责、数据所有权、依赖方向、插件边界和兼容性 |
| [dev-test-engineering](dev-test-engineering/SKILL.md) | 1.0.1 | 验收映射、分层测试、回归范围、证据复用和发布门槛 |

### 协同方式

从 `dev-workflow` 开始规划产品或版本工作流。在定义或调整模块边界和契约时使用 `dev-design-guardrails`。任务拆分时规划验证，并在实现契约、组件、集成和版本验收阶段使用 `dev-test-engineering`。

这三个 Skill 相互关联，但不是僵化的顺序链条。模块的 Beta 契约可供消费后，独立工作可以并行开展；设计和测试指导也可以按需单独使用。

## 全局安装

安装器会复制完整的 Skill 目录，包括 references 和元数据。可以安全重复执行：它只更新带有本仓库管理标记的目录；遇到同名但不属于本仓库管理的目录时会跳过。安装器不会修改应用设置或删除已有的用户 Skills。

### macOS 和 Linux

在克隆后的仓库目录中运行：

```sh
sh scripts/install-skills.sh
```

选择目标工具：

```sh
sh scripts/install-skills.sh --target codex,claude-code,opencode,minimax-code,qoder,codebuddy
sh scripts/install-skills.sh --target claude-code
sh scripts/install-skills.sh --help
```

### Windows

使用 Windows PowerShell 5.1+ 或 PowerShell 7：

```powershell
.\scripts\install-skills.ps1
.\scripts\install-skills.ps1 -Target "codex,claude-code,opencode,minimax-code,qoder,codebuddy"
.\scripts\install-skills.ps1 -Target claude-code -DryRun
```

如果 PowerShell 阻止运行本地脚本，可解除这个克隆文件的阻止后重试：

```powershell
Unblock-File .\scripts\install-skills.ps1
```

Windows 也可以通过 WSL 或 Git Bash 等兼容 POSIX 的 Shell 运行 macOS/Linux 命令。一般 Windows 环境建议使用原生 PowerShell 安装器。

### 安装目录

| 工具 | 全局 Skills 目录 |
|---|---|
| Codex | `~/.agents/skills`；设置 `CODEX_HOME` 时使用 `$CODEX_HOME/skills` |
| OpenCode | 兼容目录 `~/.agents/skills` |
| MiniMax Code | 共享用户目录 `~/.agents/skills` |
| Qoder IDE/CLI | 兼容目录 `~/.agents/skills` |
| Claude Code | `~/.claude/skills` |
| CodeBuddy Code | `~/.codebuddy/skills` |

Codex、OpenCode、MiniMax Code 和 Qoder 共用 `~/.agents/skills` 中的一份副本，避免重复安装。Windows 中的 `~` 表示当前用户的配置目录。各工具可能允许通过自身配置修改或关闭这些目录的发现行为，请以对应工具的最新文档为准。

如果显式设置了 `CODEX_HOME`，Codex 安装目标会改为 `CODEX_HOME/skills`。也可以通过 `AI_SKILLS_AGENTS_DIR`、`AI_SKILLS_CLAUDE_DIR` 和 `AI_SKILLS_CODEBUDDY_DIR` 覆盖安装目录；这些变量必须设置为绝对路径。

使用 `--dry-run`（PowerShell 参数为 `-DryRun`）预览操作。如果目标工具没有立即发现新 Skill，请关闭并重新启动或刷新该工具。

### 安装行为

- 写入前检查三个源 Skill 均包含 `SKILL.md`。
- 复制完整 Skill 目录，保留 references 和其他文件。
- 只更新带有本仓库所有权标记的安装目录。
- 遇到没有管理标记的同名目录时跳过，避免覆盖用户内容；请自行检查并处理冲突。
- 不修改工具配置、不安装工具应用、不请求管理员权限，也不删除非本安装器管理的文件。
- 拉取仓库更新后再次运行，可以更新本安装器管理的 Skill 副本。

## 项目文档

- [贡献指南](CONTRIBUTING.md)
- [行为准则](CODE_OF_CONDUCT.md)
- [安全策略](SECURITY.md)
- [支持说明](SUPPORT.md)
- [变更记录](CHANGELOG.md)
- [MIT 许可](LICENSE)

## Skill 格式与兼容性

每个 Skill 都是一个目录，包含 `SKILL.md`，也可以包含 references、脚本和界面元数据。本项目尽量采用可移植的 Agent Skills 目录格式。不同工具在 frontmatter 支持、自动调用、刷新行为和策略控制方面可能存在差异。

格式和路径说明请参考各工具的官方文档：

- [Codex Skills](https://developers.openai.com/codex/skills)
- [Claude Code Skills](https://code.claude.com/docs/en/skills)
- [OpenCode Skills](https://opencode.ai/docs/skills)
- [MiniMax Code](https://github.com/MiniMax-AI/minimax-code) 和 [MCode Stack 安装说明](https://github.com/MiniMax-AI/mcode-stack)
- [Qoder Skills](https://docs.qoder.com/qoder/skills)
- [CodeBuddy Skills](https://www.codebuddy.ai/docs/cli/skills)

本仓库的 Skills 和文档采用 MIT 许可；单个文件另有说明时除外。
