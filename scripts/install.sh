#!/bin/bash
set -e

echo "=========================================="
echo "  AI Factory Installer"
echo "=========================================="

# 颜色
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# 检查 git
if ! command -v git &> /dev/null; then
    echo -e "${RED}❌ git 未安装${NC}"
    exit 1
fi

# 检查 node（可选）
if command -v node &> /dev/null; then
    NODE_VERSION=$(node -v)
    echo -e "${GREEN}✓ Node.js: $NODE_VERSION${NC}"
else
    echo -e "${YELLOW}⚠ Node.js 未安装（可选，用于本地开发）${NC}"
fi

echo ""
echo "=== 1. 初始化 Git Submodules ==="

# 添加 submodule（如果尚未存在）
if [ ! -d "skills" ] || [ ! -f "skills/README.md" ]; then
    echo "添加 ai-factory-skills submodule..."
    git submodule add https://github.com/ai-native-software-factory/ai-factory-skills.git skills
else
    echo -e "${GREEN}✓ skills/ 已存在${NC}"
fi

if [ ! -d "templates" ] || [ ! -f "templates/README.md" ]; then
    echo "添加 ai-factory-templates submodule..."
    git submodule add https://github.com/ai-native-software-factory/ai-factory-templates.git templates
else
    echo -e "${GREEN}✓ templates/ 已存在${NC}"
fi

echo ""
echo "=== 2. 初始化 submodule ==="
git submodule update --init --recursive

echo ""
echo "=== 3. 验证目录结构 ==="

check_dir() {
    if [ -d "$1" ]; then
        echo -e "${GREEN}✓ $1${NC}"
    else
        echo -e "${RED}✗ $1 缺失${NC}"
        exit 1
    fi
}

check_dir "agents"
check_dir "config"
check_dir "scripts"
check_dir "skills"
check_dir "templates"

echo ""
echo "=== 4. 配置 Token ==="

if [ ! -f "config/tokens.yaml" ]; then
    if [ -f "config/tokens.example.yaml" ]; then
        cp config/tokens.example.yaml config/tokens.yaml
        echo -e "${YELLOW}⚠ 已创建 config/tokens.yaml，请编辑填入真实 token${NC}"
    fi
else
    echo -e "${GREEN}✓ config/tokens.yaml 已存在${NC}"
fi

echo ""
echo "=========================================="
echo -e "${GREEN}✅ AI Factory 安装完成！${NC}"
echo "=========================================="
echo ""
echo "下一步："
echo "  1. 编辑 config/tokens.yaml 填入 token"
echo "  2. 查看 agents/ 了解可用角色"
echo "  3. 查看 skills/ 了解各角色 Skills"
echo ""
