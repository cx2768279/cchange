# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 项目概述

cchange 是一个跨平台的 ClaudeCode 环境切换工具，用于管理不同环境的 Anthropic API 密钥。核心是单个 Python 脚本，通过平台特定的包装器在 Windows、macOS 和 Linux 上运行。

## 常用命令

### 运行和测试
```bash
# 直接运行主脚本（需要 Python）
python3 cchange --help

# 测试添加环境
python3 cchange add test "apikey=1234,url=https://api.anthropic.com,model=claude-3"

# 测试列出环境
python3 cchange list

# 测试切换环境
python3 cchange test
```

### 设置执行权限（Unix 系统）
```bash
chmod +x cchange cchange-config.sh cchange-install.sh
```

## 核心架构

### 文件结构
- `cchange` - 主 Python 脚本（470行），包含所有核心逻辑
- `cchange-config.sh` - macOS/Linux shell 配置脚本，设置 cchange 函数别名
- `cchange-install.sh` - 安装脚本，设置执行权限
- `cchange.bat` - Windows CMD 启动器
- `cchange.ps1` - Windows PowerShell 启动器

### 配置系统

配置文件位置：
- Unix: `~/.cchange_config.json`
- Windows: `%APPDATA%\.cchange_config.json`

配置 JSON 结构：
```json
{
  "_vendors": {
    "vendor_key": {
      "name": "厂商名称",
      "base_url": "API 地址",
      "auth_type": "api_key 或 oauth_token",
      "default_model": "默认模型"
    }
  },
  "_environments": {
    "env_name": {
      "api_key": "...",  // 或 oauth_token
      "base_url": "...",
      "model": "..."
    }
  },
  "_model_aliases": {}
}
```

### 主脚本关键函数

- `load_vendors()` - 加载默认和自定义厂商配置
- `load_config()` / `save_config()` - 配置文件读写
- `get_all_environments()` / `save_environment()` - 环境管理
- `parse_api_key_string()` - 解析配置字符串
- `switch_environment()` - 生成平台特定的环境变量设置命令
- `interactive_add_environment()`()` - 交互式环境添加

### 预设厂商

DEFAULT_VENDORS 包含：
- 火山 (ark.cn-beijing.volces.com) - OAuth 认证
- deepseek (api.deepseek.com) - API Key 认证
- 百炼 (dashscope.aliyuncs.com) - API Key 认证
- 智普 (open.bigmodel.cn) - API Key 认证
- claude (api.anthropic.com) - API Key 认证

### 平台适配逻辑

主脚本使用 `platform.system()` 检测操作系统：
- Windows: 生成 `set VAR=value` 命令
- Unix: 生成 `export VAR='value'` 命令

各平台包装脚本负责：
- 找到 Python 解释器
- 执行主脚本
- 解析输出并设置环境变量（PowerShell 脚本处理此逻辑）

## 开发注意事项

### 配置键规范化
支持多种配置键变体：
- api_key / apikey
- oauth_token / oauthtoken
- base_url / url

### 环境变量
设置以下环境变量：
- `ANTHROPIC_API_KEY` 或 `ANTHROPIC_OAUTH_TOKEN`
- `ANTHROPIC_BASE_URL`
- `ANTHROPIC_MODEL`
- `ANTHROPIC_SMALL_FAST_MODEL`（与 ANTHROPIC_MODEL 相同）
- `CCHANGE_CURRENT_ENV`（当前环境名称）

### 敏感值处理
所有显示敏感值的地方（如 `list_environments()`、`show_current_env()`）都会进行掩码处理，只显示前4位和后4位。
