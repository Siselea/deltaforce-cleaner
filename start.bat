@echo off
chcp 65001 >nul
cd /d "%~dp0"

rem 优先用 pythonw（无控制台窗口），回退到 python
set "PYW="
where pythonw >nul 2>nul && set "PYW=pythonw"
if not defined PYW where python >nul 2>nul && set "PYW=python"

if not defined PYW (
  echo Python 3.9 or newer is required, with Tkinter included.
  echo Download: https://www.python.org/downloads/
  pause
  exit /b 1
)

start "" %PYW% "%~dp0main.py"
exit /b 0
