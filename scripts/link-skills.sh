#!/bin/bash
# 将 lize-skills 中的所有 Skill 链接到 ~/.claude/skills/
# 用法: bash scripts/link-skills.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"
SKILLS_DIR="$REPO_DIR/skills"
TARGET_DIR="$HOME/.claude/skills"

# 确保目标目录存在
mkdir -p "$TARGET_DIR"

# 计数器
linked=0
skipped=0

# 遍历所有含 SKILL.md 的目录
find "$SKILLS_DIR" -name "SKILL.md" -type f | while read skill_file; do
    skill_dir="$(dirname "$skill_file")"
    skill_name="$(basename "$skill_dir")"
    target="$TARGET_DIR/$skill_name"

    # 如果已存在且不是指向我们的链接，跳过
    if [ -e "$target" ] && [ ! -L "$target" ]; then
        echo "⚠️  跳过 $skill_name（目标已存在且非 symlink）"
        skipped=$((skipped + 1))
        continue
    fi

    # 创建或更新 symlink
    ln -sfn "$skill_dir" "$target"
    echo "✅ $skill_name → $target"
    linked=$((linked + 1))
done

# 链接 setup skill（在 templates/ 中）
setup_dir="$REPO_DIR/templates/setup"
if [ -f "$setup_dir/SKILL.md" ]; then
    ln -sfn "$setup_dir" "$TARGET_DIR/setup-lize-skills"
    echo "✅ setup-lize-skills → $TARGET_DIR/setup-lize-skills"
fi

echo ""
echo "完成！共链接 Skills 到 $TARGET_DIR"
echo "重启 Claude Code 会话后生效。"
