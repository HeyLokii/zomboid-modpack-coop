# Aplica um preset grafico do ModpackCoop no viewpoint-live.properties.
# Uso: powershell -ExecutionPolicy Bypass -File Apply-GraphicsPreset.ps1 -Preset equilibrado
param(
  [Parameter(Mandatory)][ValidateSet('desempenho','equilibrado','qualidade')][string]$Preset,
  [string]$ZomboidDir = (Join-Path $env:USERPROFILE 'Zomboid')
)
$ErrorActionPreference = 'Stop'
if (Get-Process -Name ProjectZomboid64 -ErrorAction SilentlyContinue) {
  throw 'Feche o Project Zomboid antes de aplicar um preset (o Viewpoint regrava o arquivo ao sair).'
}
$presetFile = Join-Path $PSScriptRoot "..\graphics_presets\$Preset.properties"
$target = Join-Path $ZomboidDir 'viewpoint-live.properties'
if (-not (Test-Path $target)) { throw "Nao achei $target. Abra o jogo uma vez com o Viewpoint ativo e feche." }
$new = [ordered]@{}
foreach ($l in Get-Content -LiteralPath $presetFile -Encoding UTF8) {
  if ($l -match '^\s*#' -or $l -notmatch '=') { continue }
  $k, $v = $l -split '=', 2; $new[$k.Trim()] = $v.Trim()
}
$stamp = Get-Date -Format 'yyyyMMdd_HHmmss'
Copy-Item -LiteralPath $target -Destination "$target.bak-$stamp"
$seen = @{}
$out = foreach ($l in [IO.File]::ReadAllLines($target)) {
  if ($l -match '^([^#=\s][^=]*)=' -and $new.Contains($Matches[1])) { $k = $Matches[1]; $seen[$k] = 1; "$k=$($new[$k])" } else { $l }
}
$added = @($new.Keys | Where-Object { -not $seen.ContainsKey($_) } | ForEach-Object { "$_=$($new[$_])" })
[IO.File]::WriteAllText($target, ((@($out) + $added) -join "`r`n") + "`r`n", (New-Object Text.UTF8Encoding $false))
Write-Host "Preset '$Preset' aplicado: $($seen.Count) chaves alteradas, $($added.Count) adicionadas. Backup: $target.bak-$stamp"
