# AGENTS.md

面向所有 AI coding agent（Claude Code、Codex、OpenCode 等）的操作约定。仓库定位与导航见 `README.md`。

## 沟通

- 用中文回复。
- 专业术语保留英文原文（如 embedding、chunking、vector store），不强行翻译。

## 工作规则

- **Demo 一次性**：演示代码写 `scratch/`（已 gitignore），看完即弃，不提交。
- **素材进 `data/`**（已 gitignore）：文章、视频、音频、CSV 等原始素材。
- 无构建/测试体系；demo 各自独立运行即可。

## Git

- 默认不执行 `git add`、`git commit` 等写操作。完成修改后，在回复末尾用代码块给出 commit message，由用户复制后自行提交。`git status`、`git diff`、`git log` 等只读命令不受限制。
- 例外：用户明确下令提交（如「提交一下」「commit」）时，才执行 `git add` 和 `git commit`。授权只对当次指令有效；只暂存本次任务改动的文件，不用 `git add -A` 或 `git add .`。
- 每次提交前，先确认当前分支，再执行 `git fetch -p` 检查本地与远程是否同步。如果不在 `main`、本地落后远程或已分叉，暂停提交，告诉我分支和差异，等我确认后再继续；如果只是有未推送的提交，提交后顺带提醒即可。
- **不要自动推送**：`git push` 默认由用户手动执行。用户明确下令推送（如「推送」「push」）时才执行，授权只对当次指令有效；要求提交不等于要求推送。
- 同步远程分支时使用 `git fetch -p && git rebase`，不使用 `git pull`。
- commit message 用中文写，专业术语保留英文。首行一句话概括改动；改动较多时空一行，按文件或主题列出要点。
- Author 沿用本机 git config，不加 `--author`，不修改 `user.name`、`user.email`。
- AI 参与时，在 commit message 末尾空一行，用 `Co-Authored-By` 写上实际使用的完整模型型号，如 `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`。

## Memory

- 处理正事前先读 `README.md` 索引，了解已有共识。
- 写入时机：用户说"记下来 / 做个 memory"，或讨论得出明确结论时主动提议。
- 一条记忆一个文件：`memory/YYYY-MM-DD-<主题>.md`，写结论、背景与取舍理由。
- 更新优先于新增：同一话题更新原文件；结论被推翻时改 / 删旧文件，并同步 `README.md` 索引。

## Agent skills

- **Issue tracker**：GitHub Issues（`gh` CLI），详见 `docs/agents/issue-tracker.md`。
- **Triage labels**：五个 canonical 角色用默认 label 名，详见 `docs/agents/triage-labels.md`。
- **Domain docs**：single-context 布局，详见 `docs/agents/domain.md`。
