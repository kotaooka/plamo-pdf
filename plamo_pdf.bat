@echo off
setlocal
set MODEL=8b
if exist "%~dp0model.txt" set /p MODEL=<"%~dp0model.txt"

chcp 65001 >nul
if not exist "%~dp0.venv\Scripts\python.exe" (
  echo Please run setup.bat first.
  pause
  exit /b 1
)
if "%~1"=="" (
  echo Drag and drop PDF files onto plamo_pdf.bat.
  pause
  exit /b 1
)
"%~dp0.venv\Scripts\python.exe" "%~dp0plamo_pdf.py" --model %MODEL% %*
pause
