#!/usr/bin/env bash
# 装 baoyu skills（30+ 个：配图、发布、翻译、infographic、image-cards 等）
# 解压后跑一次即可。
set -e
cd "$(dirname "$0")/.."

command -v npx >/dev/null || { echo "❌ 请先装 Node.js: https://nodejs.org/"; exit 1; }
command -v bun >/dev/null || { echo "⚠️  推荐装 bun（baoyu skills 用它跑脚本）: curl -fsSL https://bun.sh/install | bash"; }

echo "📦 从官方源安装 baoyu skills (jimliu/baoyu-skills)..."
npx -y skills add jimliu/baoyu-skills

echo "✅ baoyu skills 装好"
echo "📍 humanizer-zh 已随仓库自带，无需额外安装"
echo ""
echo "下一步："
echo "  1. 配 API key：cp .env.example .env，按提示填"
echo "  2. 在 Claude Code 里说「帮我把所有 {{占位符}} 改成我的信息」"
echo "  3. 拷一份文章模板：cp -r _article-template my-first-article"
