<#
.SYNOPSIS
ClaudeCode Environment Switcher

.DESCRIPTION
Manage Anthropic API keys for different environments in ClaudeCode

.PARAMETER Command
The command to execute: add, switch, list, or current

.PARAMETER Args
Additional arguments for the command

.EXAMPLE
cchange.ps1 add A "apikey=sk-ant-...1234,url=https://api.anthropic.com,model=claude-3"

.EXAMPLE
cchange.ps1 A

.EXAMPLE
cchange.ps1 list
#>

param (
    [Parameter(ValueFromRemainingArguments=$true)]
    [string[]]$Args
)

function Get-PythonPath {
    $pythonVersions = @("python3", "python")
    
    foreach ($pythonVersion in $pythonVersions) {
        try {
            $result = & $pythonVersion -c "import sys; print('ok')" 2>$null
            if ($LASTEXITCODE -eq 0) {
                return $pythonVersion
            }
        }
        catch {
            continue
        }
    }
    
    return $null
}

function Invoke-CchangeCommand {
    param (
        [string[]]$Arguments
    )

    $pythonPath = Get-PythonPath
    if (-not $pythonPath) {
        Write-Host "Error: Python not found. Please make sure Python is installed and in PATH." -ForegroundColor Red
        return
    }

    $scriptPath = Join-Path $PSScriptRoot "cchange"

    try {
        $command = if ($Arguments.Count -gt 0) { $Arguments[0] } else { "" }

        # Handle switch command without subcommand
        # Skip help flags and known commands (consistent with Python logic)
        $skipPatterns = @("list", "current", "l", "c", "switch", "add", "s", "a")
        $isSkipPattern = $skipPatterns | Where-Object { $command -eq $_ -or $command.StartsWith($_) }
        if ($Arguments.Count -eq 1 -and -not $isSkipPattern -and -not ($command.StartsWith("--")) -and -not ($command.StartsWith("-"))) {
            $commandOutput = & $pythonPath $scriptPath $command
        } else {
            $commandOutput = & $pythonPath $scriptPath $Arguments
        }

        if ($commandOutput -match '^export ') {
            # Parse export commands and set PowerShell variables
            $commandOutput -split ';' | ForEach-Object {
                $cmd = $_.Trim()
                if ($cmd -match '^export (\w+)='(.*)''$') {
                    # Handle single-quoted values: export VAR='value'
                    $variableName = $matches[1]
                    $variableValue = $matches[2]
                    Set-Item -Path "env:$variableName" -Value $variableValue
                    Set-Variable -Name $variableName -Value $variableValue -Scope Global
                } elseif ($cmd -match '^export (\w+)=(.*)$') {
                    # Handle unquoted values: export VAR=value
                    $variableName = $matches[1]
                    $variableValue = $matches[2]
                    Set-Item -Path "env:$variableName" -Value $variableValue
                    Set-Variable -Name $variableName -Value $variableValue -Scope Global
                }
            }
            Write-Host "Successfully switched to environment '$command'" -ForegroundColor Green
        } elseif ($commandOutput -match '^set ') {
            # Parse set commands (CMD style) and set PowerShell variables
            $commandOutput -split [environment]::NewLine | ForEach-Object {
                $cmd = $_.Trim()
                if ($cmd -match '^set (\w+)=(.*)$') {
                    $variableName = $matches[1]
                    $variableValue = $matches[2]
                    Set-Item -Path "env:$variableName" -Value $variableValue
                    Set-Variable -Name $variableName -Value $variableValue -Scope Global
                }
            }
            Write-Host "Successfully switched to environment '$command'" -ForegroundColor Green
        } else {
            Write-Host $commandOutput
        }
    } catch {
        Write-Host "Error executing command: $_" -ForegroundColor Red
    }
}

# If no arguments provided, show help
if ($Args.Count -eq 0) {
    $pythonPath = Get-PythonPath
    if ($pythonPath) {
        $scriptPath = Join-Path $PSScriptRoot "cchange"
        & $pythonPath $scriptPath --help
    } else {
        Write-Host "Error: Python not found. Please make sure Python is installed and in PATH." -ForegroundColor Red
    }
    return
}

Invoke-CchangeCommand -Arguments $Args
