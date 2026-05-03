#Requires -Version 5.1
# UTF-8 konsol (Turkce mesajlar)
try { [Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false) } catch { }
<#
.SYNOPSIS
  GitHub CLI ile yerel repoda origin yokken public repo oluşturur ve main dalını push eder.
  Önkoşul: gh auth login
#>
$ErrorActionPreference = "Continue"
$gh = Join-Path ${env:ProgramFiles} "GitHub CLI\gh.exe"
if (-not (Test-Path $gh)) {
  Write-Error "GitHub CLI bulunamadı: $gh`nKurulum: winget install GitHub.cli"
  exit 1
}
$repoRoot = Split-Path -Parent $PSScriptRoot
Set-Location $repoRoot

$null = & $gh auth status 2>&1
if ($LASTEXITCODE -ne 0) {
  Write-Host "GitHub oturumu yok. Önce çalıştırın: gh auth login" -ForegroundColor Yellow
  exit 1
}
$ErrorActionPreference = "Stop"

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
