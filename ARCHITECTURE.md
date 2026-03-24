# Genesis 双模式架构

## 模式 A：独立版（Standalone）

Genesis 作为独立产品运行，自带 LLM 推理。

```bash
# 安装
git clone git@github.com:AShan0227/genesis.git
cd genesis && pnpm install && pnpm build

# 配置
cd ~/my-project
genesis init --template amazon  # 选择企业模板
export DEEPSEEK_API_KEY=your-key

# 运行
genesis up --port 4201

# Web Dashboard
cd packages/web && pnpm dev  # → http://localhost:3000
```

**特点：**
- 7 个 Agent 各自调 DeepSeek（或任意 OpenAI 兼容 API）推理
- CEO 拆解 → CTO Review → 多 Agent 并行 → Advocate 质疑 → CEO 综合
- 完整的记忆/学习/蒸馏/风控
- 不需要 OpenClaw

**适用场景：** 开源用户、团队部署、另一台电脑

---

## 模式 B：OpenClaw Skill 版（Embedded）

Genesis 作为 OpenClaw 的 Skill 运行，推理由 OpenClaw 主 agent 完成。

```
你 → OpenClaw (Opus 4.6)
      ├── 读 Genesis 经验 (GET /api/v1/experiences)
      ├── 扮演 7 个角色做推理（Opus 级别）
      ├── 写回 Genesis 记忆 (POST /api/v1/tasks)
      └── Genesis runtime 负责：记忆存储、经验检索、睡眠蒸馏、状态管理
```

**安装：**
```bash
# Genesis runtime 需要在后台跑
genesis up --port 4201

# 安装 Skill 到 OpenClaw
cp -r skills/genesis ~/.openclaw/workspace/skills/
```

**特点：**
- 推理用 OpenClaw 的模型（Opus 4.6），质量最高
- Genesis 不消耗 LLM token，只做记忆层
- 15 分钟自动监控 + 每晚蒸馏
- 通过 Telegram/Discord 推送结果

**适用场景：** 个人使用、最强推理+最强记忆组合

---

## 对比

| | 独立版 | Skill 版 |
|---|---|---|
| 推理模型 | DeepSeek / 自配 | OpenClaw 主 agent (Opus 4.6) |
| 推理质量 | 取决于配置的模型 | 最高（Opus 级别）|
| Genesis LLM 成本 | 有（每个 Agent 调 API）| 零（推理不走 Genesis）|
| 需要 OpenClaw | ❌ 不需要 | ✅ 需要 |
| 记忆/学习/蒸馏 | ✅ 完整 | ✅ 完整 |
| 实时监控/推送 | ❌ 需自建 | ✅ OpenClaw cron 自带 |
| 适合谁 | 开源用户、团队 | 个人用户、追求最强 |
