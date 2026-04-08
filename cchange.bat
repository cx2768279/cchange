@echo off
REM cchange.bat - Windows CMD launcher for cchange

REM Try to find and execute the cchange script
REM First try with the .py extension (most reliable on Windows)
if exist "%~dp0cchange.py" (
    python3 "%~dp0cchange.py" %*
    if errorlevel 1 (
        python "%~dp0cchange.py" %*
    )
    goto :done
)

REM Fallback: try without .py extension (for Linux-style shebang scripts on Windows)
python3 "%~dp0cchange" %*
if errorlevel 1 (
    python "%~dp0cchange" %*
)
if errorlevel 1 (
    goto :error
)
goto :done

:error
echo Error: Python not found. Please make sure Python is installed and in PATH.
pause

:done
