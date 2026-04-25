#!/bin/bash

# 🚀 AI Tools Landing Page - 一键自动化部署
# 这个脚本会帮你自动创建 GitHub 仓库并部署网站

set -e

echo "==========================================="
echo "🤖 AI 工具网站 - 自动化部署脚本"
echo "==========================================="
echo ""

# 检查是否已设置 GitHub Token
if [ -z "$GITHUB_TOKEN" ]; then
    echo "❌ 需要 GitHub Personal Access Token"
    echo ""
    echo "📝 获取步骤："
    echo "1. 访问：https://github.com/settings/tokens"
    echo "2. 点击 'Generate new token (classic)'"
    echo "3. 选择过期时间（建议 30 天或更久）"
    echo "4. 勾选权限：repo (全部)"
    echo "5. 生成 Token"
    echo "6. 复制 Token"
    echo ""
    echo "7. 然后运行：export GITHUB_TOKEN=你的_token"
    echo ""
    echo "或者直接在下方输入你的 GitHub Token:"
    read -sp "Token: " GITHUB_TOKEN
    echo ""
fi

if [ -z "$GITHUB_USERNAME" ]; then
    echo ""
    read -p "请输入你的 GitHub 用户名：" GITHUB_USERNAME
fi

REPO_NAME="ai-tools-landing"

# 创建仓库 API 调用
echo ""
echo "📦 正在创建 GitHub 仓库：$REPO_NAME..."

RESPONSE=$(curl -s -X POST https://api.github.com/user/repos \
    -H "Authorization: token $GITHUB_TOKEN" \
    -H "Accept: application/vnd.github.v3+json" \
    -d "{\"name\": \"$REPO_NAME\", \"private\": false, \"description\": \"🏆 Best AI Tools of 2026 - Top rated AI software and tools\"}")

# 检查响应
if echo "$RESPONSE" | grep -q "message"; then
    if echo "$RESPONSE" | grep -q "Already using"; then
        echo "⚠️  仓库已存在，将使用现有仓库"
    else
        echo "❌ 创建仓库失败：$RESPONSE"
        exit 1
    fi
else
    echo "✅ 仓库创建成功！"
fi

# 初始化 Git
cd /Users/algea/workspace/ai-tools-landing

if [ ! -d ".git" ]; then
    echo "📦 初始化 Git 仓库..."
    git init
    git branch -M main
fi

# 添加远程仓库
if git remote get-url origin &> /dev/null 2>&1; then
    git remote set-url origin https://${GITHUB_TOKEN}@github.com/${GITHUB_USERNAME}/${REPO_NAME}.git
else
    git remote add origin https://${GITHUB_TOKEN}@github.com/${GITHUB_USERNAME}/${REPO_NAME}.git
fi

# 添加并提交文件
echo "📝 添加文件..."
git add .
git commit -m "🚀 Initial deployment - AI Tools Landing Page"

echo "🚀 推送到 GitHub..."
git push -f origin main

echo ""
echo "==========================================="
echo "✅ 部署成功！"
echo "==========================================="
echo ""
echo "📍 你的网站地址："
echo "   https://${GITHUB_USERNAME}.github.io/${REPO_NAME}/"
echo ""
echo "📝 下一步操作："
echo "1. 在 GitHub 设置中启用 Pages："
echo "   - 访问 https://github.com/${GITHUB_USERNAME}/${REPO_NAME}/settings/pages"
echo "   - 选择 'main' 分支，'/(root)' 目录"
echo "   - 点击 'Save'"
echo ""
echo "2. 注册联盟计划（查看 REGISTRATION_GUIDE.md）"
echo ""
echo "3. 配置联盟链接后，再次运行此脚本更新网站"
echo ""
