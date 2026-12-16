# Talk with AI

用户与 AI agent 的协作对话工作区：讨论技术方案、写 demo 验证想法、评估选型。不是产品代码库。

## 导航

- `AGENTS.md` — agent 操作约定（沟通、工作规则、memory 协议）
- `memory/` — 沉淀的可靠结论，一条一文件
- `docs/agents/` — agent skills 的仓库配置（issue tracker、triage labels、domain docs）
- `scratch/` — 一次性 demo，不提交
- `data/` — 外部原始素材，不提交

## 记忆索引

- [个人知识库选型](memory/2026-07-24-knowledge-base-selection.md) — 本地 LanceDB + hybrid 检索，已在本机 demo 验证；中文 embedding 选 gemini-embedding-001 或 BGE-M3；实施移至另一项目
- [System prompt / CLAUDE.md 精简原则](memory/2026-07-26-system-prompt-slimming.md) — 只写模型推不出的约定，宁删不加；Anthropic 为 frontier 模型削减 ~70% system prompt 的实证
