@echo off
chcp 65001 >nul
cd /d "%~dp0"

rem 优先用 pythonw（无黑框），找不到时回退 python
set "PYW="
where pythonw >nul 2>nul && set "PYW=pythonw"
if not defined PYW where python >nul 2>nul && set "PYW=python"

if not defined PYW (
  echo 未找到 Python。请先安装 Python 3.9 或更新版本，安装时勾选 Tkinter。
  echo 下载地址 https://www.python.org/downloads/
  pause
  exit /b 1
)

start "" %PYW% "%~dp0main.py"
exit /b 0
