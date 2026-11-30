# AI Development Workflow Skills

[简体中文](README.md)

A reusable, plugin-first workflow for AI-assisted software development. It connects product scope, module boundaries and contracts, parallel implementation, layered verification, and documentation governance in a workflow that can be tailored to each project.

## Skills

| Skill | Version | Responsibility |
|---|---:|---|
| [dev-workflow](dev-workflow/SKILL.md) | 1.1.1 | Product scope, requirements, master task checklists and linked workstream indexes, Draft/Beta contract-first delivery, parallel work, and documentation lifecycle |
| [dev-design-guardrails](dev-design-guardrails/SKILL.md) | 1.0.2 | Module responsibilities, data ownership, dependency direction, plugin boundaries, and compatibility |
| [dev-test-engineering](dev-test-engineering/SKILL.md) | 1.0.2 | Acceptance mapping, layered verification, regression scope, evidence reuse, and release gates |

### How they work together

Start product or release planning with `dev-workflow`. Apply `dev-design-guardrails` when defining or changing module boundaries and contracts. Plan verification as work is decomposed, then use `dev-test-engineering` for contract, component, integration, and release acceptance checks.

These Skills are related, but they do not form a rigid sequence. Independent work can proceed in parallel once its Beta contract is ready for consumers. Design and test guidance can also be used on their own when appropriate.

## Install globally

The installer copies complete Skill directories, including references and metadata. It is safe to rerun: it updates only directories marked as managed by this repository and skips same-named directories it does not own. It does not edit application settings or remove existing user Skills.

### macOS and Linux

Run from the cloned repository:

```sh
sh scripts/install-skills.sh
```

Select specific targets:

```sh
sh scripts/install-skills.sh --target codex,claude-code,opencode,minimax-code,qoder,codebuddy
sh scripts/install-skills.sh --target claude-code
sh scripts/install-skills.sh --help
```

### Windows

Use Windows PowerShell 5.1+ or PowerShell 7:

```powershell
.\scripts\install-skills.ps1
.\scripts\install-skills.ps1 -Target "codex,claude-code,opencode,minimax-code,qoder,codebuddy"
.\scripts\install-skills.ps1 -Target claude-code -DryRun
```

If PowerShell blocks the local script, unblock the cloned file and run it again:

```powershell
Unblock-File .\scripts\install-skills.ps1
```

On Windows, you can also run the macOS/Linux commands in WSL or a POSIX-compatible shell such as Git Bash. The native PowerShell installer is recommended for a standard Windows setup.

### Installation directories

| Tool | Global Skills directory |
|---|---|
| Codex | `~/.agents/skills`; uses `$CODEX_HOME/skills` when `CODEX_HOME` is set |
| OpenCode | Compatibility directory: `~/.agents/skills` |
| MiniMax Code | Shared user directory: `~/.agents/skills` |
| Qoder IDE/CLI | Compatibility directory: `~/.agents/skills` |
| Claude Code | `~/.claude/skills` |
| CodeBuddy Code | `~/.codebuddy/skills` |

Codex, OpenCode, MiniMax Code, and Qoder share one copy under `~/.agents/skills` to avoid duplicate installations. On Windows, `~` refers to the current user's profile directory. Each tool may allow discovery paths to be changed or disabled in its own settings; consult its current documentation.

If `CODEX_HOME` is explicitly set, the Codex destination changes to `CODEX_HOME/skills`. You can also override install locations with `AI_SKILLS_AGENTS_DIR`, `AI_SKILLS_CLAUDE_DIR`, and `AI_SKILLS_CODEBUDDY_DIR`. These variables must contain absolute paths.

Use `--dry-run` (PowerShell: `-DryRun`) to preview the planned operations. If a target tool does not discover a new Skill immediately, close and restart or refresh it.

### Installation behavior

- Validates that all three source Skills contain `SKILL.md` before writing.
- Copies each complete Skill directory, including references and other files.
- Updates only install directories carrying this repository's ownership marker.
- Skips same-named directories without that marker to avoid overwriting user content; inspect and resolve conflicts manually.
- Does not edit tool settings, install the agent application, request administrator privileges, or remove files not managed by this installer.
- Run the installer again after pulling repository updates to refresh managed Skill copies.

## Project documents

- [Contributing](CONTRIBUTING.md)
- [Code of Conduct](CODE_OF_CONDUCT.md)
- [Security Policy](SECURITY.md)
- [Support](SUPPORT.md)
- [Changelog](CHANGELOG.en.md)
- [MIT License](LICENSE)

## Skill format and compatibility

Each Skill is a directory containing `SKILL.md`, with optional references, scripts, and UI metadata. This repository follows the portable Agent Skills directory format where possible. Agents may differ in frontmatter support, automatic invocation, refresh behavior, and policy controls.

For official format and path details, see:

- [Codex Skills](https://developers.openai.com/codex/skills)
- [Claude Code Skills](https://code.claude.com/docs/en/skills)
- [OpenCode Skills](https://opencode.ai/docs/skills)
- [MiniMax Code](https://github.com/MiniMax-AI/minimax-code) and [MCode Stack installation notes](https://github.com/MiniMax-AI/mcode-stack)
- [Qoder Skills](https://docs.qoder.com/qoder/skills)
- [CodeBuddy Skills](https://www.codebuddy.ai/docs/cli/skills)

The Skills and documentation in this repository are licensed under the MIT License unless an individual file states otherwise.
