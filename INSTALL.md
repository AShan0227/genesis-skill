# Genesis OpenClaw Skill 安装指南

## 方式一：从 GitHub Release 下载（推荐）

```bash
# 下载 .skill 文件
curl -L -o genesis.skill https://github.com/AShan0227/genesis/releases/latest/download/genesis.skill

# 解压到 OpenClaw workspace
unzip genesis.skill -d ~/.openclaw/workspace/skills/
```

## 方式二：从仓库复制

```bash
git clone git@github.com:AShan0227/genesis.git ~/Projects/genesis
cp -r ~/Projects/genesis/skills/genesis ~/.openclaw/workspace/skills/
```

## 方式三：一键部署（包含 Genesis 运行时）

```bash
git clone git@github.com:AShan0227/genesis.git ~/Projects/genesis
cd ~/Projects/genesis && bash skills/genesis/scripts/setup.sh
```

## 安装后配置

```bash
# 设置 DeepSeek API Key
export DEEPSEEK_API_KEY=your-key

# 初始化项目（选择企业模板）
cd ~/my-project
genesis init --template amazon    # 亚马逊决策文化
genesis init --template tesla     # 特斯拉工程文化
genesis init --template openai    # OpenAI 研究文化
genesis templates                 # 查看全部 22 个模板

# 启动 Genesis
genesis up --port 4201

# 启动 Web Dashboard
cd ~/Projects/genesis/packages/web && pnpm dev
# → http://localhost:3000
```

## 验证

```bash
curl -s http://localhost:4201/api/v1/state | python3 -m json.tool
```

## 可用模板（22 个）

### 企业 DNA（8 个）
| 模板 | 公司 | Agent 数 | 文化 |
|------|------|---------|------|
| `amazon` | 亚马逊 | 6 | Working Backwards + 16 准则 |
| `apple` | 苹果 | 5 | 极致产品 + 减法设计 |
| `tesla` | 特斯拉 | 5 | 第一性原理 + 五步工程法 |
| `bridgewater` | 桥水 | 5 | 极度真实 + 创意择优 |
| `openai` | OpenAI | 6 | AGI Focus + Safety |
| `berkshire` | 伯克希尔 | 5 | 去中心化 + 长期主义 |
| `bytedance` | 字节跳动 | 6 | 数据驱动 + 算法推荐 |
| `deepmind` | DeepMind | 5 | 学术严谨 + 跨学科 |

### 通用（14 个）
solo, dev-team, research, startup-10, venture-scout, agency, product-company, brain-trust, engineering-elite, writing-team, consulting-team, growth-team, lean-dev, default
