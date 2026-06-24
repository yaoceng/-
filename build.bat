@echo off
setlocal

set "MIKTEX_BIN=C:\Users\lenovo\AppData\Local\Programs\MiKTeX\miktex\bin\x64"
set "PDFLATEX=%MIKTEX_BIN%\xelatex.exe"

cd /d "%~dp0"

"%PDFLATEX%" -interaction=nonstopmode -synctex=1 -file-line-error main.tex
if errorlevel 1 goto :fail

"%PDFLATEX%" -interaction=nonstopmode -synctex=1 -file-line-error main.tex
if errorlevel 1 goto :fail

start "" "%CD%\main.pdf"
exit /b 0

:fail
echo.
echo Build failed. Check the log output above.
pause
exit /b 1