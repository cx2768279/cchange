#!/bin/bash

# Install script for cchange command

SCRIPT_DIR="/root/.openclaw/workspace/projects/cchange"

# Make sure all scripts are executable
for file in "$SCRIPT_DIR/cchange" "$SCRIPT_DIR/cchange.bat" "$SCRIPT_DIR/cchange.ps1" "$SCRIPT_DIR/cchange-config.sh"; do
    if [ -f "$file" ]; then
        chmod +x "$file"
    fi
done

# Display installation message
cat <<END
cchange command installed successfully!

Usage on macOS/Linux:
  1. Run configuration script:
     source $SCRIPT_DIR/cchange-config.sh
     
  2. Now you can use cchange commands:
     cchange add <env_name> <config>
     cchange <env_name>
     cchange list
     cchange current

Usage on Windows:
  1. Double-click cchange.bat or cchange.ps1
  2. Alternatively, run from PowerShell:
     Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
     .\\cchange.ps1 <command>

Examples:
  cchange add A "apikey=sk-ant-api-key-1234,url=https://api.anthropic.com,model=claude-3"
  cchange A
  cchange list

END
