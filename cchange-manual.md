# cchange 命令使用手册

## 概述

cchange 是一个跨平台的命令行工具，用于管理 ClaudeCode 不同环境的 Anthropic API 密钥。

## 支持平台

- macOS
- Linux
- Windows (PowerShell and Command Prompt)

## 安装和配置

### macOS/Linux 系统

1. 确保已安装 Python 3：
   ```bash
   python3 --version
   ```
   
2. 执行安装脚本（可选）：
   ```bash
   cd /usr/local/bin
   chmod +x cchange cchange-config.sh cchange-install.sh
   ./cchange-install.sh
   ```
   
3. 配置 shell 环境：
   ```bash
   source /usr/local/bin/cchange-config.sh
   ```
   
4. 验证安装：
   ```bash
   cchange --help
   ```

### Windows 系统

#### 方法 1：使用批处理文件（推荐用于命令提示符）

1. 确保已安装 Python 3。
2. 双击 `cchange.bat` 文件，或者在命令提示符中运行：
   ```cmd
   cd C:\Path\To\cchange
   cchange.bat --help
   ```

#### 方法 2：使用 PowerShell 脚本（推荐用于 PowerShell）

1. 确保已安装 Python 3。
2. 在 PowerShell 中设置执行策略：
   ```powershell
   Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
   ```
3. 执行命令：
   ```powershell
   cd C:\Path\To\cchange
   .\cchange.ps1 --help
   ```

## 命令格式

### 添加/更新环境

```bash
cchange add <env_name> "<config>"
# 或
cchange a <env_name> "<config>"
```

**参数说明：**
- `<env_name>`：环境名称（如：A、B、dev、prod）
- `<config>`：配置字符串，格式为 `apikey=xxx,url=yyy,model=zzz`

**支持的配置项：**
- apikey：API 密钥（必填）
- url：API 基础 URL（可选，默认：https://api.anthropic.com）
- model：默认模型（可选，默认：claude-3）
- base_url：API 基础 URL（与 url 相同，可选）
- oauth_token：OAuth 令牌（可选）

**示例：**
```bash
cchange add A "apikey=sk-ant-api-key-1234,url=https://api.anthropic.com,model=claude-3"
cchange add B "apikey=sk-ant-api-key-5678,url=https://api.anthropic.com/v2,model=claude-3-sonnet"
```

### 切换环境

```bash
cchange <env_name>
# 或
cchange switch <env_name>
# 或
cchange s <env_name>
```

**参数说明：**
- `<env_name>`：要切换到的环境名称

**示例：**
```bash
cchange A        # 切换到环境 A
cchange switch B # 切换到环境 B
cchange s prod   # 切换到生产环境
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

## 配置文件

配置文件存储位置：

- macOS/Linux：`~/.cchange_config.json`
- Windows：`%APPDATA%\.cchange_config.json`（通常为 C:\Users\YourName\AppData\Roaming\.cchange_config.json）

配置文件格式：
```json
{
  "A": {
    "apikey": "sk-ant-api-key-1234",
    "url": "https://api.anthropic.com",
    "model": "claude-3"
  },
  "B": {
    "apikey": "sk-ant-api-key-5678",
    "base_url": "https://api.anthropic.com/v2",
    "model": "claude-3-sonnet"
  },
  "dev": {
    "apikey": "sk-ant-api-key-9012",
    "url": "https://dev.api.anthropic.com",
    "model": "claude-3-haiku"
  }
}
```

## 环境变量

cchange 会设置以下环境变量：

- `CCHANGE_CURRENT_ENV`：当前活跃的环境名称
- `ANTHROPIC_API_KEY`：API 密钥
- `ANTHROPIC_OAUTH_TOKEN`：OAuth 令牌（如果配置了）
- `ANTHROPIC_BASE_URL`：API 基础 URL（如果配置了）
- `ANTHROPIC_MODEL`：默认模型（如果配置了）

## 使用场景

### 1. 开发环境和生产环境切换

```bash
cchange add dev "apikey=sk-ant-dev-key,url=https://dev.api.anthropic.com,model=claude-3"
cchange add prod "apikey=sk-ant-prod-key,url=https://api.anthropic.com,model=claude-3-sonnet"

cchange dev  # 切换到开发环境
cchange prod # 切换到生产环境
```

### 2. 使用不同的模型

```bash
cchange add haiku "apikey=sk-ant-api-key,model=claude-3-haiku"
cchange add sonnet "apikey=sk-ant-api-key,model=claude-3-sonnet"

cchange haiku  # 使用轻量级模型
cchange sonnet # 使用高性能模型
```

### 3. 使用代理或私有 API

```bash
cchange add proxy "apikey=sk-ant-api-key,url=https://proxy.anthropic.com"
cchange proxy # 使用代理 API
```

## 故障排除

### 1. 命令未找到

**问题**：`cchange: command not found`

**解决方法**：
- 确保已正确配置环境变量
- 运行 `source cchange-config.sh`（在 macOS/Linux 上）
- 或者使用完整路径：`/usr/local/bin/cchange`

### 2. Python 未找到

**问题**：`Error: python3 not found`

**解决方法**：
- 安装 Python 3（推荐 3.8 或更高版本）
- 确保 Python 路径已添加到系统 PATH 中

### 3. 权限问题

**问题**：无法写入配置文件

**解决方法**：
- 在 macOS/Linux 上，确保有写入权限
- 在 Windows 上，以管理员身份运行

### 4. 环境未找到

**问题**：`Error: Environment 'X' not found`

**解决方法**：
- 确保已使用 `cchange add` 命令添加该环境
- 检查 `cchange list` 输出以确认环境存在

## 自动化集成

### 在脚本中使用

```bash
# 设置环境变量
source /usr/local/bin/cchange-config.sh

# 切换到特定环境
cchange A

# 运行代码
python3 my_script.py
```

### 在 CI/CD 中使用

```yaml
# GitHub Actions example
name: Test with cchange
on: [push]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Set up Python
        uses: actions/setup-python@v4
        with:
          python-version: "3.x"
      - name: Install dependencies
        run: |
          pip install anthropic
          sudo cp cchange /usr/local/bin/
          sudo chmod +x /usr/local/bin/cchange
          source /usr/local/bin/cchange-config.sh
      - name: Configure environment
        run: |
          cchange add test "apikey=${{ secrets.ANTHROPIC_API_KEY }}"
          cchange test
      - name: Run tests
        run: python -m pytest
```

## 安全性注意事项

1. **API 密钥安全**：
   - 不要在公共代码库或共享环境中暴露 API 密钥
   - 配置文件存储在用户目录中，确保权限适当（chmod 600）

2. **权限**：
   - 只给需要访问的用户适当权限
   - 在生产环境中使用最小权限原则

3. **清理**：
   - 不再使用的环境及时删除
   - 定期检查和更新配置

## 更新和卸载

### 更新到新版本

1. 下载最新版本的 Python 脚本
2. 替换现有脚本并确保有执行权限
3. 重新配置（可选）

### 卸载

1. 删除脚本文件：
   ```bash
   rm -f /usr/local/bin/cchange /usr/local/bin/cchange-config.sh
   ```

2. 删除配置文件：
   ```bash
   rm -f ~/.cchange_config.json
   ```

3. 删除 shell 配置：
   - 在 `~/.bashrc` 或 `~/.zshrc` 中删除 cchange 函数定义

## 版本信息

- 支持 Python 3.6 及更高版本
- 兼容所有主要的操作系统和 shell

如有问题，请查看 GitHub 仓库或提交 issue。
