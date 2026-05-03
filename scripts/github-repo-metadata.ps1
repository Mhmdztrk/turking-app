#Requires -Version 5.1
<#
.SYNOPSIS
  GitHub'da repo açıklaması ve konu etiketleri ekler (gh repo edit).
  Önkoşul: gh auth login, origin GitHub'a işaret etmeli.
#>
$ErrorActionPreference = "Stop"
$gh = Join-Path ${env:ProgramFiles} "GitHub CLI\gh.exe"
if (-not (Test-Path $gh)) {
  Write-Error "GitHub CLI bulunamadı: $gh"
}
$repoRoot = Split-Path -Parent $PSScriptRoot
Set-Location $repoRoot

& $gh auth status 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) {
  Write-Error "GitHub oturumu yok. Önce: gh auth login"
}

$desc = "TÜRKİNG — Android kelime oyunları ve eğitici etkinlikler (Java)."
& $gh repo edit --description $desc --add-topic android --add-topic java --add-topic turkish-learning
if ($LASTEXITCODE -ne 0) {
  exit $LASTEXITCODE
}
Write-Host "Repo About / topics güncellendi."
