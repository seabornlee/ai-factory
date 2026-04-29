# AI Factory

AI Native 软件工厂——通过 Role-Based Skills 系统，让 AI Agent 协作完成从需求到上线的全流程。

## 架构

```
ai-factory/
├── agents/       # 角色定义（PO / BA / Tech Lead / QA / DevOps / Developer）
├── config/      # 配置文件（tokens / 权限）
├── scripts/     # 安装脚本
├── skills/      → submodule: ai-factory-skills
└── templates/   → submodule: ai-factory-templates
```

## 快速开始

```bash
# 克隆主包
git clone https://github.com/ai-native-software-factory/ai-factory.git
cd ai-factory

# 安装（会自动拉取 submodule）
./scripts/install.sh

# 编辑配置
vim config/tokens.yaml
```

## 角色

| 角色 | 职责 |
|------|------|
| **PO** | 需求可行性、商业模式、竞品分析 |
| **BA** | 用户故事地图、需求细化 |
| **Tech Lead** | 项目初始化、技术方案、代码审查 |
| **QA** | 测试用例、BDD Spec 检查 |
| **DevOps** | CI/CD 流水线、环境管理 |
| **Developer** | 代码开发（RN / Node） |
| **Coordinator** | 多 Agent 协调、冲突仲裁 |

## Submodules

| 模块 | Repo | 说明 |
|------|------|------|
| `skills/` | [ai-factory-skills](https://github.com/ai-native-software-factory/ai-factory-skills) | 所有角色的 Skills 文档 |
| `templates/` | [ai-factory-templates](https://github.com/ai-native-software-factory/ai-factory-templates) | 项目脚手架模板 |

## 更新 Submodules

```bash
./scripts/pull-latest.sh
```

## 许可证

MIT
