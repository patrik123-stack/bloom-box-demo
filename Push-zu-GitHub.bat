@echo off
chcp 65001 >nul
cd /d "%~dp0"

where git >nul 2>&1
if errorlevel 1 (
  echo Git ist nicht installiert: https://git-scm.com/download/win
  pause
  exit /b 1
)

if not exist ".git" (
  echo Erstes Mal: Repository initialisieren...
  git init
  git branch -M main
)

git add .
git status
echo.
set /p DOCOMMIT="Aenderungen committen? (j/n): "
if /i "%DOCOMMIT%"=="j" (
  git commit -m "Bloom Box Website"
)

git remote remove origin 2>nul
git remote add origin https://github.com/patrik123-stack/bloom-box-demo.git

echo.
echo Wenn auf GitHub schon eine README liegt, VOR dem Push einmal ausfuehren:
echo   git pull origin main --allow-unrelated-histories
echo.
echo Jetzt Push...
git push -u origin main
if errorlevel 1 (
  echo.
  echo Fehler? Siehe GITHUB-PUSH-HILFE.txt
  pause
  exit /b 1
)

echo.
echo Fertig. GitHub Pages: Repo - Settings - Pages - Branch main, / (root)
echo Live-URL: https://patrik123-stack.github.io/bloom-box-demo/
pause
