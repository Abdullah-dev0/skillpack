# Usage: .\install.ps1 [-Target claude|codex|cursor]   (default: claude)
# Copies skills into the agent's skills folder. Same-named skill folders are overwritten.
# For claude it also copies CLAUDE.md (if none exists).
param([ValidateSet('claude','codex','cursor')][string]$Target = 'claude')
$ErrorActionPreference = 'Stop'
$src = $PSScriptRoot
$dst = Join-Path $HOME ".$Target"
New-Item -ItemType Directory -Force "$dst\skills" | Out-Null
Copy-Item "$src\skills\*" "$dst\skills" -Recurse -Force
Write-Host "Skills copied to $dst\skills"
if ($Target -eq 'claude') {
  if (-not (Test-Path "$dst\CLAUDE.md")) { Copy-Item "$src\CLAUDE.md" "$dst\CLAUDE.md" }
  else { Write-Host "CLAUDE.md exists, left unchanged. Merge $src\CLAUDE.md by hand." }
}
Write-Host 'Done. Restart the agent.'
