# cchange - ClaudeCode 环境切换工具

跨平台的 ClaudeCode 环境切换工具，支持管理不同环境的 Anthropic API 密钥。

## 功能特性

- ✅ **自动操作系统检测**：无需手动配置，自动识别并适配 Windows、macOS 和 Linux
- ✅ **统一命令格式**：在所有平台上使用相同的命令
- ✅ **支持多种配置**：API 密钥、基础 URL、默认模型等
- ✅ **配置持久化**：自动保存和加载配置信息
- ✅ **简洁的命令接口**：支持添加、切换、列表、显示当前环境等操作

## 文件结构

```
cchange/
├── cchange              # 主 Python 脚本（支持跨平台）
├── cchange-config.sh    # macOS/Linux 环境配置脚本
├── cchange-install.sh   # macOS/Linux 一键安装脚本
├── cchange.bat          # Windows 命令提示符执行脚本
├── cchange.ps1          # Windows PowerShell 执行脚本
└── cchange-manual.md    # 详细使用手册
```

## 快速开始

### macOS/Linux 系统

1. **进入项目目录**
   ```bash
   cd /root/.openclaw/workspace/projects/cchange
   ```

2. **安装和配置**
   ```bash
   chmod +x cchange cchange-config.sh cchange-install.sh
   ./cchange-install.sh
   ```

3. **使用命令**
   ```bash
   cchange add A "apikey=sk-ant-api-key-1234,url=https://api.anthropic.com,model=claude-3"
   cchange A
   cchange list
   ```

### Windows 系统

#### 使用命令提示符：

```cmd
# 进入项目目录
cd C:\Path\To\cchange

# 直接运行
cchange.bat --help
```

#### 使用 PowerShell：

```powershell
# 进入项目目录
cd C:\Path\To\cchange

# 允许执行脚本
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser

# 运行脚本
.\cchange.ps1 --help
```

## 命令格式

### 添加环境
```bash
cchange add <env_name> "<config>"
```

**示例：**
```bash
cchange add A "apikey=sk-ant-api-key-1234,url=https://api.anthropic.com,model=claude-3"
```

### 切换环境
```bash
cchange <env_name>
```

**示例：**
```bash
cchange A
```

### 列出所有环境
```bash
cchange list
# 或
cchange l
```

### 显示当前环境
```bash
cchange current
# 或
cchange c
```

### 显示帮助信息
```bash
cchange --help
```

## 配置格式

配置字符串采用 `key1=value1,key2=value2` 的格式：

```
apikey=xxx              # 必选 - Anthropic API 密钥
url=yyy                 # 可选 - API 基础 URL（默认：https://api.anthropic.com）
model=zzz               # 可选 - 默认模型（默认：claude-3）
base_url=aaa            # 可选 - 与 url 相同（别名）
oauth_token=bbb         # 可选 - OAuth 令牌（代替 API 密钥）
```

**示例配置：**
```
apikey=sk-ant-api-key-1234,url=https://api.anthropic.com,model=claude-3-sonnet
```

## 配置文件位置

- **Windows**：`%APPDATA%\.cchange_config.json`
- **macOS/Linux**：`~/.cchange_config.json`

## 详细文档

请查看 `cchange-manual.md` 文件获取完整的使用说明和故障排除信息。

## 系统要求

- Python 3.6 或更高版本
- 支持的操作系统：
  - macOS 10.12 及更高版本
  - Linux（所有常见的发行版）
  - Windows 10 及更高版本（PowerShell 5.0 或更高）

## 开发和修改

如果需要修改或扩展功能：

1. 主要逻辑在 `cchange` Python 脚本中
2. 各个平台的入口点在对应的脚本中（`.bat`、`.ps1`、`.sh`）
3. 配置文件格式使用 JSON

## 许可证

MIT License

## 作者

OpenClaw AI Assistant
