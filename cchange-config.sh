#!/bin/bash

# Configuration script for cchange command
SCRIPT_DIR="/Users/chengxianglou/Downloads/cchange/"
PYTHON_SCRIPT="${SCRIPT_DIR}/cchange"

# Check if Python script exists
if [ ! -f "$PYTHON_SCRIPT" ]; then
    echo "Error: Python script not found at $PYTHON_SCRIPT"
    return 1
fi

# Check if Python is available
if ! command -v python3 &>/dev/null; then
    echo "Error: python3 not found"
    return 1
fi

# Function to create or update alias
update_alias() {
    local rc_file="$1"
    local alias_name="cchange"
    local alias_cmd="cchange"
    local function_name="cchange"
    
    # Check if function already exists
    if grep -q "function $function_name" "$rc_file" 2>/dev/null; then
        return
    fi
    
    if grep -q "alias $alias_name" "$rc_file" 2>/dev/null; then
        return
    fi
    
    # Create function to execute Python script directly
    cat <<END >>"$rc_file"

# cchange command alias
cchange() {
    local python_script="$PYTHON_SCRIPT"
    if [ ! -f "$python_script" ]; then
        echo "Error: cchange Python script not found at $python_script"
        return 1
    fi
    
    if ! command -v python3 &>/dev/null; then
        echo "Error: python3 not found"
        return 1
    fi
    
    # Run Python script and evaluate its output
    local cmd_output="$(python3 "$python_script" "$@" 2>&1)"
    if [[ $cmd_output == export* ]]; then
        eval "$cmd_output"
    else
        echo "$cmd_output"
    fi
}
END
}

# Detect current shell
if [ -n "$ZSH_VERSION" ]; then
    # Zsh shell
    update_alias "$HOME/.zshrc"
elif [ -n "$BASH_VERSION" ]; then
    # Bash shell
    update_alias "$HOME/.bashrc"
else
    echo "Unsupported shell. Please use bash or zsh."
fi

echo "cchange command configuration completed successfully!"
echo "Please run 'source ~/.bashrc' (for bash) or 'source ~/.zshrc' (for zsh) to use the command."
