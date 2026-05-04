#!/usr/bin/env bash
# 一键把本仓库推到 GitHub,生成"相关网址"字段所需的真实 URL
# 使用前提:已运行 `gh auth login`(任何方式)或导出 GITHUB_TOKEN
# 用法:bash scripts/push-to-github.sh

set -euo pipefail

REPO_NAME="xie-math-ai-helper"
REPO_DESC="小数老师助教 - 安徽省 2026 教师 AI 案例 创AI类"
VISIBILITY="public"  # 若评审尚未公示前希望私有,改为 private

cd "$(dirname "$0")/.."

# 1. 创建仓库
if gh auth status >/dev/null 2>&1; then
    echo "[info] 已登录 GitHub,创建仓库 $REPO_NAME ..."
    gh repo create "$REPO_NAME" --"$VISIBILITY" --description "$REPO_DESC" --source=. --remote=origin --push
else
    echo "[error] 未登录 GitHub。先运行: gh auth login"
    echo "        或导出 GITHUB_TOKEN 环境变量"
    exit 1
fi

# 2. 输出可填进信息表的 URL
USER=$(gh api user -q .login)
URL="https://github.com/${USER}/${REPO_NAME}"
echo ""
echo "==================================="
echo " 仓库已发布: $URL"
echo "==================================="
echo ""
echo "请把以上 URL 填入《创AI案例信息表》的'相关网址'字段。"
