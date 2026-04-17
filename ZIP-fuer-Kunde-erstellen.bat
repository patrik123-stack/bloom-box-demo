@echo off
chcp 65001 >nul
cd /d "%~dp0"

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$here = Get-Location; $files = @('index.html','angebot.html','anlaesse.html','ueber-uns.html','kontakt.html','anfahrt.html','drucken.html','styles.css','print.css','main.js','LESE-MICH-KUNDE.txt','PDF-erstellen.bat','PDF-erstellen.ps1','ZIP-fuer-Kunde-erstellen.bat'); $paths = $files | ForEach-Object { Join-Path $here $_ }; $missing = $paths | Where-Object { -not (Test-Path $_) }; if ($missing) { Write-Host 'Fehlende Dateien:' $missing; exit 1 }; $out = Join-Path $here 'bloom-box-website.zip'; if (Test-Path $out) { Remove-Item $out -Force }; Compress-Archive -LiteralPath $paths -DestinationPath $out -Force; Write-Host 'OK: ' $out; (Get-Item $out).Length | ForEach-Object { Write-Host ('Groesse: ' + $_ + ' Bytes') }"

if errorlevel 1 (
  echo Fehler beim Erstellen der ZIP.
  pause
  exit /b 1
)

echo.
echo Fertig. Die Datei bloom-box-website.zip liegt in diesem Ordner.
pause
