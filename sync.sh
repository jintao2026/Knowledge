#!/bin/bash
# 手动同步脚本

cd "/Users/user/Desktop/Knowledge/Knowledge" || exit 1

echo "🔄 开始同步..."

# 检查是否有更改
if git diff --quiet && git diff --staged --quiet; then
    echo "✅ 没有更改需要同步"
    exit 0
fi

git add -A
git commit -m "Sync: $(date '+%Y-%m-%d %H:%M')"
git push

echo "✅ 同步完成！"