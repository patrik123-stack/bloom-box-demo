# Erzeugt Bloom-Box-Website.pdf aus drucken.html (Microsoft Edge im Headless-Modus).
$ErrorActionPreference = "Stop"
$dir = $PSScriptRoot
$html = Join-Path $dir "drucken.html"
$pdf = Join-Path $dir "Bloom-Box-Website.pdf"

if (-not (Test-Path $html)) {
  Write-Error "Datei fehlt: $html"
  exit 1
}

$candidates = @(
  (Join-Path ${env:ProgramFiles} "Microsoft\Edge\Application\msedge.exe"),
  (Join-Path ${env:ProgramFiles(x86)} "Microsoft\Edge\Application\msedge.exe")
)
$edge = $candidates | Where-Object { Test-Path $_ } | Select-Object -First 1

if (-not $edge) {
  Write-Error "Microsoft Edge wurde nicht gefunden. Bitte drucken.html im Browser öffnen und mit Strg+P als PDF speichern."
  exit 1
}

$uri = ([System.Uri](Resolve-Path $html)).AbsoluteUri

if (Test-Path $pdf) {
  Remove-Item $pdf -Force
}

$args = @(
  "--headless",
  "--disable-gpu",
  "--run-all-compositor-stages-before-draw",
  "--virtual-time-budget=20000",
  "--print-to-pdf=$pdf",
  $uri
)

& $edge @args

if (-not (Test-Path $pdf)) {
  Write-Error "PDF wurde nicht erstellt. Alternative: drucken.html öffnen, Strg+P, Als PDF speichern."
  exit 1
}

$len = (Get-Item $pdf).Length
Write-Host "Fertig: $pdf ($len Bytes)"
