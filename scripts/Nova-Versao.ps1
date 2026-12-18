# Nova-Versao.ps1 — publica uma nova versão do ModpackCoop no git.
#
# Uso (na pasta ModpackCoop):
#   powershell -ExecutionPolicy Bypass -File scripts\Nova-Versao.ps1 -Versao 1.1.0          # confere, commita e cria a tag
#   powershell -ExecutionPolicy Bypass -File scripts\Nova-Versao.ps1 -Versao 1.1.0 -Enviar  # idem + git push e push da tag
#   powershell -ExecutionPolicy Bypass -File scripts\Nova-Versao.ps1 -SoConferir            # só as conferências, não muda nada
#
# Antes de rodar: escreva a seção "## X.Y.Z — DD/MM/AAAA" no CHANGELOG.md (o quê, por quê, como desfazer).
# Versão (SemVer):  MAIOR = mundo novo obrigatório (troca de build do jogo, mod de mapa ou mod que quebra save)
#                   MENOR = mod adicionado/removido ou mudança de regra do servidor (os dois PCs precisam atualizar)
#                   CORREÇÃO = docs, launcher, presets ou teclas (nada muda na lista de mods)
param(
  [string]$Versao,
  [switch]$Enviar,
  [switch]$SoConferir
)
$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
Set-Location -LiteralPath $Root
$fail = 0
function Ok($m)   { Write-Host "  [OK] $m" -ForegroundColor Green }
function Erro($m) { Write-Host "  [ERRO] $m" -ForegroundColor Red; $script:fail++ }

$manPath = Join-Path $Root 'manifest\modpack_manifest.json'
$manText = [IO.File]::ReadAllText($manPath)
$man = $manText | ConvertFrom-Json
$atual = $man.version
Write-Host "=== ModpackCoop: versão atual $atual ==="

# 1) Manifesto x modelo do servidor
$ini = [IO.File]::ReadAllText((Join-Path $Root 'host_templates\modpack_coop.ini'))
$mods = (([regex]::Match($ini, '(?m)^Mods=(.*)$').Groups[1].Value.Trim()) -split ';' | Where-Object { $_ } | ForEach-Object { $_.TrimStart('\') })
$ws   = (([regex]::Match($ini, '(?m)^WorkshopItems=(.*)$').Groups[1].Value.Trim()) -split ';' | Where-Object { $_ })
$manMods = @($man.mods | ForEach-Object { $_.id })
if (($mods -join ';') -eq ($manMods -join ';')) { Ok "Mods= do modelo igual ao manifesto ($($manMods.Count), mesma ordem)" } else { Erro 'Mods= de host_templates\modpack_coop.ini diferente do manifesto (ids ou ordem)' }
if ((($ws | Sort-Object) -join ';') -eq ((@($man.workshop_items) | Sort-Object) -join ';')) { Ok "WorkshopItems= igual ao manifesto ($($ws.Count))" } else { Erro 'WorkshopItems= diferente do manifesto' }
$cli = @([IO.File]::ReadAllLines((Join-Path $Root 'host_templates\client_default_mods.txt')) | ForEach-Object { if ($_ -match 'mod\s*=\s*\\?([^,]+),') { $Matches[1].Trim() } })
if ($cli.Count -eq 0 -or (($cli -join ';') -eq ($manMods -join ';'))) { Ok 'client_default_mods.txt coerente' } else { Erro 'host_templates\client_default_mods.txt diferente do manifesto' }

# 2) Segurança: nada de senha/token preenchido no modelo
foreach ($k in 'Password','RCONPassword','DiscordToken','WebhookAddress') {
  $v = [regex]::Match($ini, "(?m)^$k=(.*)$").Groups[1].Value.Trim()
  if ($v) { Erro "$k está preenchido em host_templates\modpack_coop.ini (não publique senhas)" }
}
if ([regex]::Match($ini, '(?m)^DoLuaChecksum=(.*)$').Groups[1].Value.Trim() -ne 'true') { Erro 'DoLuaChecksum precisa ser true' } else { Ok 'DoLuaChecksum=true, sem senhas no modelo' }

# 3) Scripts PowerShell: BOM e sintaxe
foreach ($ps in Get-ChildItem -LiteralPath (Join-Path $Root 'scripts') -Filter *.ps1) {
  $b = [IO.File]::ReadAllBytes($ps.FullName)
  if (-not ($b.Length -ge 3 -and $b[0] -eq 0xEF -and $b[1] -eq 0xBB -and $b[2] -eq 0xBF)) { Erro "$($ps.Name) sem BOM UTF-8 (acentos quebram no PowerShell 5.1)" }
  $e = $null; [void][System.Management.Automation.Language.Parser]::ParseFile($ps.FullName, [ref]$null, [ref]$e)
  if ($e.Count) { Erro "$($ps.Name): $($e.Count) erro(s) de sintaxe" } else { Ok "$($ps.Name) ok" }
}

if ($SoConferir) {
  if ($fail) { Write-Host "`n$fail problema(s)." -ForegroundColor Red; exit 1 } else { Write-Host "`nTudo certo." -ForegroundColor Green; exit 0 }
}

# 4) Versão nova
if ($Versao -notmatch '^\d+\.\d+\.\d+$') { Erro 'Informe -Versao no formato X.Y.Z (ex.: 1.1.0)' }
else {
  $nova = [version]$Versao
  if ($nova -lt [version]$atual) { Erro "A versão $Versao é menor que a atual ($atual)" }
  if ((git tag --list "v$Versao")) { Erro "A tag v$Versao já existe" }
  $cl = [IO.File]::ReadAllText((Join-Path $Root 'CHANGELOG.md'))
  if ($cl -notmatch "(?m)^## $([regex]::Escape($Versao))\b") { Erro "CHANGELOG.md não tem a seção '## $Versao — DD/MM/AAAA'" } else { Ok "CHANGELOG.md tem a seção $Versao" }
}
if ($fail) { Write-Host "`n$fail problema(s). Nada foi alterado." -ForegroundColor Red; exit 1 }

if ([version]$Versao -gt [version]$atual) {
  $manText = [regex]::Replace($manText, '("version"\s*:\s*")[^"]+(")', "`${1}$Versao`${2}", 1)
  [IO.File]::WriteAllText($manPath, $manText, (New-Object Text.UTF8Encoding $false))
  Ok "manifest version: $atual -> $Versao"
}
git add -A
if (git status --porcelain) { git commit -m "Versão $Versao" | Out-Null; Ok 'Commit criado' } else { Ok 'Nada novo para commitar' }
git tag -a "v$Versao" -m "ModpackCoop $Versao"
Ok "Tag v$Versao criada"
if ($Enviar) { git push; git push origin "v$Versao"; Ok 'Enviado para o GitHub' }
else { Write-Host "`nPara enviar: git push; git push origin v$Versao" }
