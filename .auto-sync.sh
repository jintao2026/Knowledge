#!/bin/bash
# Obsidian Vault 自动同步脚本

VAULT_PATH="/Users/user/Desktop/Knowledge/Knowledge"
LOG_FILE="$VAULT_PATH/.sync.log"

cd "$VAULT_PATH" || exit 1

# 记录开始时间
echo "=== $(date '+%Y-%m-%d %H:%M:%S') 开始同步 ===" >> "$LOG_FILE"

# 检查是否有更改
if git diff --quiet && git diff --staged --quiet; then
    echo "没有更改需要同步" >> "$LOG_FILE"
    exit 0
fi

# 添加所有更改
git add -A

# 提交
git commit -m "Auto sync: $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE" 2>&1

# 推送
git push >> "$LOG_FILE" 2>&1

echo "同步完成" >> "$LOG_FILE"