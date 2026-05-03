#Requires -Version 5.1
try { [Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false) } catch { }
<#
.SYNOPSIS
  GitHub'da repo açıklaması ve konu etiketleri ekler (gh repo edit).
  Önkoşul: gh auth login, origin GitHub'a işaret etmeli.
#>
$ErrorActionPreference = "Continue"
$gh = Join-Path ${env:ProgramFiles} "GitHub CLI\gh.exe"
if (-not (Test-Path $gh)) {
  Write-Error "GitHub CLI bulunamadı: $gh"
  exit 1
}
$repoRoot = Split-Path -Parent $PSScriptRoot
Set-Location $repoRoot

$null = & $gh auth status 2>&1
if ($LASTEXITCODE -ne 0) {
  Write-Host "GitHub oturumu yok. Önce: gh auth login" -ForegroundColor Yellow
  exit 1
}
$ErrorActionPreference = "Stop"

$desc = "TÜRKİNG — Android kelime oyunları ve eğitici etkinlikler (Java)."
& $gh repo edit --description $desc --add-topic android --add-topic java --add-topic turkish-learning
if ($LASTEXITCODE -ne 0) {
  exit $LASTEXITCODE
}
Write-Host "Repo About / topics güncellendi."
