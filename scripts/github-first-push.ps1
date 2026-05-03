#Requires -Version 5.1
<#
.SYNOPSIS
  GitHub CLI ile yerel repoda origin yokken public repo oluşturur ve main dalını push eder.
  Önkoşul: gh auth login
#>
$ErrorActionPreference = "Stop"
$gh = Join-Path ${env:ProgramFiles} "GitHub CLI\gh.exe"
if (-not (Test-Path $gh)) {
  Write-Error "GitHub CLI bulunamadı: $gh`nKurulum: winget install GitHub.cli"
}
$repoRoot = Split-Path -Parent $PSScriptRoot
Set-Location $repoRoot

& $gh auth status 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) {
  Write-Error "GitHub oturumu yok. Önce çalıştırın: gh auth login"
}

$remotes = git remote
if ($remotes -match "origin") {
  Write-Host "origin zaten tanımlı. Push için: git push -u origin main"
  exit 0
}

Write-Host "GitHub'da repo oluşturuluyor ve push ediliyor..."
& $gh repo create --public --source=. --remote=origin --push
if ($LASTEXITCODE -ne 0) {
  exit $LASTEXITCODE
}
Write-Host "Tamamlandı."
