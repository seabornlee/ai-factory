#!/bin/bash
set -e

echo "=== AI Factory: 验证安装完整性 ==="

ERRORS=0

# 检查必要目录
for dir in agents config scripts skills templates; do
    if [ ! -d "$dir" ]; then
        echo "✗ $dir/ 缺失"
        ERRORS=$((ERRORS + 1))
    else
        echo "✓ $dir/"
    fi
done

# 检查 submodule 是否正确链接
if [ -f "skills/.git" ] || [ -d "skills/.git" ]; then
    echo "✓ skills/ 是 git submodule"
else
    echo "✗ skills/ 不是 submodule（可能需要运行 install.sh）"
    ERRORS=$((ERRORS + 1))
fi

if [ -f "templates/.git" ] || [ -d "templates/.git" ]; then
    echo "✓ templates/ 是 git submodule"
else
    echo "✗ templates/ 不是 submodule（可能需要运行 install.sh）"
    ERRORS=$((ERRORS + 1))
fi

# 检查 config
if [ ! -f "config/tokens.example.yaml" ]; then
    echo "✗ config/tokens.example.yaml 缺失"
    ERRORS=$((ERRORS + 1))
fi

echo ""
if [ $ERRORS -eq 0 ]; then
    echo "✅ 验证通过"
    exit 0
else
    echo "❌ 验证失败，$ERRORS 个错误"
    exit 1
fi
