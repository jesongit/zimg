#!/bin/sh
set -e

# 粥粥图床 - Docker Entrypoint 脚本
# 功能: 读取环境变量并替换 HTML 中的占位符

echo "🚀 启动粥粥图床..."

# 检查是否设置了备案号环境变量
if [ -n "$ICP_NUMBER" ]; then
    echo "📋 检测到备案号环境变量: $ICP_NUMBER"
    # 替换 index.html 中的占位符
    sed -i "s|{{ICP_NUMBER}}|$ICP_NUMBER|g" /usr/share/nginx/html/index.html
    echo "✅ 备案号已更新到页面"
else
    echo "⚠️  未设置备案号环境变量，使用默认值"
    # 移除占位符，显示默认文本
    sed -i "s|{{ICP_NUMBER}}|此处填写备案号|g" /usr/share/nginx/html/index.html
fi

# 启动 Nginx
echo "🌐 启动 Nginx..."
exec nginx -g 'daemon off;'
