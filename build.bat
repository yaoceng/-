@echo off
setlocal

cd /d "%~dp0"

where xelatex >nul 2>&1
if errorlevel 1 (
    echo 错误：未找到 xelatex。
    echo 请安装 MiKTeX 或 TeX Live，并确保 xelatex 已加入系统 PATH。
    pause
    exit /b 1
)

xelatex -interaction=nonstopmode -synctex=1 -file-line-error main.tex
if errorlevel 1 goto :fail

xelatex -interaction=nonstopmode -synctex=1 -file-line-error main.tex
if errorlevel 1 goto :fail

start "" "%CD%\main.pdf"
exit /b 0

:fail
echo.
echo Build failed. Check the log output above.
pause
exit /b 1