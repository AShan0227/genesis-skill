<p align="center">
  <h1 align="center">🐉 Genesis Skill</h1>
  <p align="center">Self-evolving AI company as an OpenClaw skill</p>
</p>

<p align="center">
  <a href="#quick-start"><strong>Quick Start</strong></a> ·
  <a href="#what-is-genesis"><strong>What is Genesis</strong></a> ·
  <a href="#templates"><strong>22 Templates</strong></a> ·
  <a href="#standalone"><strong>Standalone Version</strong></a>
</p>

---

## What is Genesis?

Genesis is a **self-evolving multi-agent AI company** that runs locally. 7 specialized agents collaborate with adversarial debate, risk gates, and experience learning.

**This repo is the OpenClaw Skill version** — your OpenClaw agent (e.g. Opus 4.6) does the reasoning, Genesis handles memory, learning, and distillation.

> Looking for the standalone version? → [AShan0227/genesis](https://github.com/AShan0227/genesis) (includes full runtime + CLI + Web Dashboard)

## Quick Start

### 1. Install Genesis Runtime

```bash
git clone git@github.com:AShan0227/genesis.git ~/Projects/genesis
cd ~/Projects/genesis && pnpm install && pnpm build

# Initialize with a company template
cd ~/my-project
genesis init --template amazon  # or tesla, openai, berkshire, bytedance...
export DEEPSEEK_API_KEY=your-key
genesis up --port 4201
```

### 2. Install the Skill

```bash
# Option A: Copy from this repo
cp -r . ~/.openclaw/workspace/skills/genesis/

# Option B: Download .skill package
curl -L -o genesis.skill https://github.com/AShan0227/genesis-skill/releases/latest/download/genesis.skill
unzip genesis.skill -d ~/.openclaw/workspace/skills/
```

### 3. Use

Just say "创世" or "genesis" to your OpenClaw agent. It will:

1. **Read Genesis memory** — pull graduated experiences as context
2. **Embody 7 roles** — Bezos (CEO), Feynman (Research), Dalio (Analysis), Munger (Adversarial), Musk (Engineering), Graham (Writing), Feynman-X (Cross-domain)
3. **Write back to Genesis** — results become new experiences for future tasks
4. **Learn over time** — nightly distillation promotes good experiences, decays bad ones

## Architecture

```
You → OpenClaw (Opus 4.6) → Embody 7 roles → Genesis API (memory only)
                                                ├── Experience retrieval
                                                ├── Knowledge graph
                                                ├── Sleep distillation
                                                └── Auto-skill creation
```

- **Reasoning**: Your OpenClaw agent (best model available)
- **Memory**: Genesis runtime (localhost:4201)
- **Cost**: Genesis LLM = $0 (only memory operations)

## 22 Company Templates

### Enterprise DNA (8) — Real executives, real culture

| Template | Company | Agents | Culture |
|----------|---------|--------|---------|
| `amazon` | 亚马逊 | 6 | Working Backwards + 16 Leadership Principles |
| `apple` | 苹果 | 5 | Extreme product craft + secrecy |
| `tesla` | 特斯拉 | 5 | First principles + 5-step engineering |
| `bridgewater` | 桥水 | 5 | Radical truth + idea meritocracy |
| `openai` | OpenAI | 6 | AGI focus + safety parity |
| `berkshire` | 伯克希尔 | 5 | Decentralization + long-termism |
| `bytedance` | 字节跳动 | 6 | Data-driven + algorithm recommendation |
| `deepmind` | DeepMind | 5 | Academic rigor + cross-disciplinary |

### Generic (14)
solo · dev-team · research · startup-10 · venture-scout · agency · product-company · brain-trust · engineering-elite · writing-team · consulting-team · growth-team · lean-dev · default

```bash
genesis init --template tesla     # Elon Musk's way
genesis init --template berkshire # Warren Buffett's way
genesis templates                 # See all 22
```

## Key Features

- 🧠 **Semantic Memory** — Embedding-based similarity (not keyword matching)
- 🌙 **Sleep Distillation** — Nightly learning: experiences probation → graduated
- 🛡️ **Risk Gate** — Auto-blocks high-stakes operations
- ⚔️ **Devil's Advocate** — Built-in adversarial challenge for every decision
- 🔧 **Auto-Skill Creation** — Detects repeated patterns, creates tools automatically
- 🔒 **Security** — Shell sandbox, path boundaries, API auth, rate limiting

## Standalone Version

For the full standalone product (no OpenClaw needed):

```bash
git clone git@github.com:AShan0227/genesis.git
cd genesis && bash skills/genesis/scripts/setup.sh
```

Includes: CLI, Web Dashboard, 22 templates, full LLM inference, everything.

## License

MIT
