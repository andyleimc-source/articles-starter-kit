# Articles Starter Kit · 基于 Claude Code 的自媒体写作系统

> 一套帮你**用 Claude Code 高效产出长文 + 配图 + 多平台发布**的工作流模板。
> 把"写文章 → 出图 → 去 AI 味 → 发公众号 / 小红书 / X"全流程沉淀成项目规则，让 Claude 每次进来就知道怎么干。

**原作者**：老雷（Andy）· 微信公众号「雷码工坊笔记」
**License**：MIT（你随便拿去用、改、商用，留个出处就行）

---

## 这套东西解决什么

我自己用它在 1 个月里发了 10+ 篇长文 + 几十张配图，主要痛点：

1. **每次让 Claude 写都要重新对齐风格** → 沉淀成 `WRITING.md` + `BRAND.md`，Claude 进来自动读
2. **配图想 SVG 自己撸结果 1 小时白干** → 强制走 baoyu skills（image-cards / cover-image / imagine / diagram / infographic）
3. **文章 AI 味重发出去被骂** → 定稿前必跑 `humanizer-zh` skill，24 类 AI 痕迹一次扫
4. **发公众号图片粘不上、caption 丢失、封面被当摘要** → 沉淀成发布前 checklist + `md-to-wechat.py` 转换脚本
5. **小红书引流被限流** → 硬规则禁词清单 + 替代 CTA

## 不是给你什么

- ❌ **不是**自动发文工具——发布最后一步仍需你确认
- ❌ **不是**通用写作模板——风格规则带强烈个人色彩（叙事驱动、产品人视角、SaaS 老兵共同记忆），你需要按 `WRITING.md` 里的 `{{占位符}}` 改成你自己的
- ❌ **不内置** baoyu skills——一个 `install-skills.sh` 拉官方最新版，避免版本漂移

---

## 5 分钟启动

```bash
# 1. clone
git clone https://github.com/YOUR_USERNAME/articles-starter-kit my-articles
cd my-articles

# 2. 装依赖
brew install bun ffmpeg     # macOS；其它平台见对应包管理器
./scripts/install-skills.sh # 拉 baoyu skills 官方版

# 3. 配 API key
cp .env.example .env        # 至少填一个图片 API key

# 4. 用 Claude Code 打开
claude
```

第一次进 Claude 直接说：

> 帮我把 CLAUDE.md / AGENTS.md / WRITING.md / BRAND.md 里所有 `{{占位符}}` 改成我的信息。我的信息：笔名 xxx / 公司 xxx / 公众号 xxx / 主色 xxx

然后：

```bash
cp -r _article-template my-first-article
cd my-first-article
```

对 Claude 说：

> 我要写一篇关于 {{话题}} 的文章。先读 WRITING.md，然后跟我聊 3 个问题确认选题（核心观点 / 目标读者 / 个人切入点），不要先动笔。

---

## 仓库结构

```
.
├── README.md              ← 你正在读
├── LICENSE                ← MIT
├── CLAUDE.md              ← Claude Code 项目协作规则（先脱敏占位符）
├── AGENTS.md              ← Codex CLI 同款规则
├── WRITING.md             ← 写作风格规范（写文章前必读）
├── BRAND.md               ← 品牌视觉规范（配图前必读）
├── .env.example           ← API key 模板
├── .gitignore
├── .claude/skills/humanizer-zh/   ← MIT，去 AI 味，随仓库自带
├── .agents/skills/humanizer-zh/   ← 同上，Codex 用
├── scripts/
│   ├── install-skills.sh  ← 一键装 baoyu skills（官方版）
│   ├── md-to-wechat.py    ← Markdown → 公众号兼容格式
│   ├── md2docx.sh         ← Markdown → docx
│   └── img-filter.lua     ← pandoc 过滤器
└── _article-template/     ← 空文章目录模板
    ├── article.md         ← 按 7 段叙事弧线预填
    ├── image/             ← 配图目录
    ├── image_describe.md  ← 图片说明模板
    └── promotion.md       ← 多平台推广文案模板
```

---

## 核心理念

1. **故事性 > 论点性**：发生了什么 → 我想到了什么 → 更大的规律 → 指向未来
2. **个人经历是杠杆**：具体到年份、场景、感官细节，让读者跟你一起回忆
3. **去 AI 味是硬流程**：humanizer-zh 不跑不发，粗体压到 ≤10
4. **配图统一品牌色**：文章里的加粗色 = 配图里的强调色 = 一套色觉系统
5. **小红书反引流**：所有可读文字（caption / 图卡 / tag）禁止任何"关注公众号 / 加微信"
6. **配图禁止自己撸 SVG**：一律走 baoyu skills，已踩过坑

详见 `WRITING.md` 和 `CLAUDE.md`。

---

## 致谢

- [jimliu/baoyu-skills](https://github.com/jimliu/baoyu-skills) — 30+ Claude Code 配图 / 发布 / 翻译 skills
- [op7418/Humanizer-zh](https://github.com/op7418/Humanizer-zh) — 去 AI 味 skill（已随仓库自带）
- [Anthropic Claude Code](https://claude.com/claude-code) — 让这套工作流成立的底层工具

## 反馈

欢迎 issue / PR。如果你用这套写出了东西，[在公众号「雷码工坊笔记」留言](#) 告诉我。

---

## License

MIT © 2026 Andy Lei (老雷) · 雷码工坊笔记
