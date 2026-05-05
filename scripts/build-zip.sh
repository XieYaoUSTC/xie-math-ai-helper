#!/usr/bin/env bash
# 一键打包"配套资源 ZIP"用于安徽省教师 AI 案例创AI类提交
# 用法:bash scripts/build-zip.sh

set -euo pipefail
cd "$(dirname "$0")/.."

DATE=$(date +%Y%m%d)
PKG_NAME="小数老师助教-配套资源-${DATE}"
TMPDIR=$(mktemp -d)
DEST="${TMPDIR}/${PKG_NAME}"

mkdir -p "${DEST}"/{01_提交主件,02_设计与开发,03_配套资源,04_数据与素材模板,05_参考材料}

# 1. 提交主件(信息表 + 报告 + 视频脚本)
cp 创AI案例信息表-v0.1.md   "${DEST}/01_提交主件/"
cp dist/创AI案例信息表-v0.1.docx "${DEST}/01_提交主件/" 2>/dev/null || true
cp 开发与应用报告-v0.1.md   "${DEST}/01_提交主件/"
cp dist/开发与应用报告-v0.1.docx "${DEST}/01_提交主件/" 2>/dev/null || true
cp 演示视频脚本-v0.1.md     "${DEST}/01_提交主件/"
cp dist/演示视频脚本-v0.1.docx "${DEST}/01_提交主件/" 2>/dev/null || true

# 2. 设计与开发(PRD + 提示词)
cp PRD-错题诊断助手.md      "${DEST}/02_设计与开发/"
cp 智能体提示词.md          "${DEST}/02_设计与开发/"

# 3. 配套资源(题库 + 教师手册 + 问卷 + 基线试卷)
cp 题库-v2.md               "${DEST}/03_配套资源/"
cp 题库-v2.json             "${DEST}/03_配套资源/"
cp 教师使用手册-v0.2.md     "${DEST}/03_配套资源/"
cp dist/教师使用手册-v0.2.docx "${DEST}/03_配套资源/" 2>/dev/null || true
cp 学生匿名问卷-v0.1.md     "${DEST}/03_配套资源/"
cp dist/学生匿名问卷-v0.1.docx "${DEST}/03_配套资源/" 2>/dev/null || true
cp 基线测验试卷.md          "${DEST}/03_配套资源/"
cp dist/基线测验试卷.docx   "${DEST}/03_配套资源/" 2>/dev/null || true

# 4. 数据与素材模板(待填空表)
cp AB实验数据表.csv         "${DEST}/04_数据与素材模板/"

# 5. 参考材料(原始通知)
cp -r _attachments          "${DEST}/05_参考材料/" 2>/dev/null || true

# README
cat > "${DEST}/README.md" <<'EOF'
# 小数老师助教 · 配套资源包

> 安徽省 2026 年教师人工智能应用案例征集 · 创 AI 类
> 作者:张孟 · 合肥市蜀山区湖东小学 · 小学数学教师

## 目录结构

| 目录 | 内容 | 提交角色 |
|---|---|---|
| 01_提交主件 | 案例信息表、开发与应用报告、演示视频脚本 | **提交必交主件** |
| 02_设计与开发 | PRD、5 节点智能体提示词全集 | 配套资源 |
| 03_配套资源 | 50 题双层错因题库(MD+JSON)、教师使用手册、学生问卷、基线试卷 | 配套资源 |
| 04_数据与素材模板 | AB 实验数据表(W4 终测后回填) | 配套资源 |
| 05_参考材料 | 安徽省教育厅原始通知与官方模板 | 备查 |

## 提交流程

1. 信息表 docx → 打印 → 张孟签名 → 单位盖章 → 扫描为 PDF
2. 开发与应用报告 docx 直接上传(W4 数据回填后)
3. 演示视频:按脚本拍摄 → 剪映剪辑 → MP4 1080p ≤8 分钟
4. 本目录全部内容 zip → 配套资源压缩包

## 联系

- 张孟 · 合肥市蜀山区湖东小学
- 15255635465
- 仓库:https://github.com/SerendipitySLR/xie-math-ai-helper
EOF

# 打包
cd "${TMPDIR}"
zip -qr "${PKG_NAME}.zip" "${PKG_NAME}"
mv "${PKG_NAME}.zip" /root/Xie/教育/dist/

# 清理临时目录
rm -rf "${TMPDIR}"

ls -lh /root/Xie/教育/dist/${PKG_NAME}.zip
echo ""
echo "==================================="
echo " 配套资源包已生成"
echo " /root/Xie/教育/dist/${PKG_NAME}.zip"
echo "==================================="
