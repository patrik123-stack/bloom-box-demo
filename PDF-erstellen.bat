@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo Erzeuge Bloom-Box-Website.pdf ...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0PDF-erstellen.ps1"
if errorlevel 1 (
  echo.
  echo --- Manuell: drucken.html im Browser öffnen, Strg+P, "Als PDF speichern" ---
  pause
  exit /b 1
)
echo.
pause
