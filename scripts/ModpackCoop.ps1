# ModpackCoop - launcher portátil (Windows PowerShell 5.1+, sem dependências).
# Abra pelo ModpackCoop.bat na pasta raiz do projeto.
param([string]$Action = '')

$ErrorActionPreference = 'Stop'
$Root      = Split-Path -Parent $PSScriptRoot
$Manifest  = Get-Content -LiteralPath (Join-Path $Root 'manifest\modpack_manifest.json') -Raw -Encoding UTF8 | ConvertFrom-Json
# Nome do servidor/mundo vem do manifesto (v1.1.0: mundo novo 'modpack_coop2'; o antigo 'modpack_coop' fica intacto).
$World     = if ($Manifest.server_name) { [string]$Manifest.server_name } else { 'modpack_coop' }
$Zomboid   = Join-Path $env:USERPROFILE 'Zomboid'
$BackupDir = Join-Path $Root '_backups'
$LockName  = 'modpack_host.json'

function Write-Title($t) { Write-Host ''; Write-Host "=== $t ===" -ForegroundColor Cyan }
function Write-Ok($t)    { Write-Host "  [OK] $t" -ForegroundColor Green }
function Write-Bad($t)   { Write-Host "  [!!] $t" -ForegroundColor Red }
function Write-Warn2($t) { Write-Host "  [..] $t" -ForegroundColor Yellow }
function Pause-Key       { Write-Host ''; Read-Host 'Enter para voltar ao menu' | Out-Null }
function Stamp           { Get-Date -Format 'yyyyMMdd_HHmmss' }

function Test-GameRunning {
  return [bool](Get-Process -Name 'ProjectZomboid64','ProjectZomboid32' -ErrorAction SilentlyContinue)
}
function Assert-GameClosed {
  if (Test-GameRunning) { throw 'O Project Zomboid está aberto. Feche o jogo (Sair pelo menu) e tente de novo.' }
}

# ---------- Detecção de Steam / PZ / Workshop ----------
function Get-SteamRoot {
  foreach ($k in 'HKCU:\Software\Valve\Steam','HKLM:\SOFTWARE\WOW6432Node\Valve\Steam','HKLM:\SOFTWARE\Valve\Steam') {
    try {
      $p = Get-ItemProperty -Path $k -ErrorAction Stop
      foreach ($n in 'SteamPath','InstallPath') { if ($p.$n -and (Test-Path $p.$n)) { return ($p.$n -replace '/','\') } }
    } catch {}
  }
  foreach ($c in "${env:ProgramFiles(x86)}\Steam", "$env:ProgramFiles\Steam") { if (Test-Path $c) { return $c } }
  return $null
}
function Get-SteamLibraries($steam) {
  $libs = New-Object System.Collections.Generic.List[string]
  if ($steam) { $libs.Add($steam) }
  $vdf = Join-Path $steam 'steamapps\libraryfolders.vdf'
  if ($steam -and (Test-Path $vdf)) {
    foreach ($m in [regex]::Matches((Get-Content $vdf -Raw), '"path"\s+"([^"]+)"')) {
      $p = $m.Groups[1].Value -replace '\\\\','\'
      if ((Test-Path $p) -and -not $libs.Contains($p)) { $libs.Add($p) }
    }
  }
  return $libs
}
function Get-Paths {
  $steam = Get-SteamRoot
  $libs  = if ($steam) { Get-SteamLibraries $steam } else { @() }
  $game = $null; $ws = @()
  foreach ($l in $libs) {
    $g = Join-Path $l 'steamapps\common\ProjectZomboid'
    if (-not $game -and (Test-Path (Join-Path $g 'ProjectZomboid64.exe'))) { $game = $g }
    $w = Join-Path $l 'steamapps\workshop\content\108600'
    if (Test-Path $w) { $ws += $w }
  }
  [pscustomobject]@{ Steam = $steam; Game = $game; Workshop = $ws; Zomboid = $Zomboid }
}
function Find-WorkshopItem($paths, $id) {
  foreach ($w in $paths.Workshop) { $p = Join-Path $w $id; if (Test-Path $p) { return $p } }
  return $null
}

# ---------- Backups de configuração ----------
function Backup-Files([string[]]$files, [string]$label) {
  $dest = Join-Path $BackupDir "configs_$(Stamp)_$label"
  $i = 2; $base = $dest
  while (Test-Path -LiteralPath $dest) { $dest = "$base`_$i"; $i++ }   # nunca sobrescreve um backup
  New-Item -ItemType Directory -Force -Path $dest | Out-Null
  $n = 0
  foreach ($f in $files) {
    if (Test-Path -LiteralPath $f) {
      $rel = $f.Substring($Zomboid.Length).TrimStart('\')
      $t = Join-Path $dest $rel
      New-Item -ItemType Directory -Force -Path (Split-Path $t) | Out-Null
      Copy-Item -LiteralPath $f -Destination $t; $n++
    }
  }
  Write-Ok "Backup de $n arquivo(s) em $dest"
  return $dest
}

# ---------- ZombieBuddy (carregador de mods Java) ----------
# Igual à "Manual Installation" do próprio ZombieBuddy (doc/Installation.md do item 3619862853):
# copia libs\ZombieBuddy.jar e libs\zbNative.dll do item da Workshop para a pasta do jogo e
# põe -agentlib:zbNative no ProjectZomboid64.json (com backup). Nada é baixado fora da Steam.
function Install-ZombieBuddy($paths) {
  $src = Find-WorkshopItem $paths '3619862853'
  if (-not $src) { Write-Bad 'ZombieBuddy (3619862853) ainda não foi baixado pela Steam.'; return }
  $libs = Join-Path $src 'mods\ZombieBuddy\libs'
  foreach ($f in 'ZombieBuddy.jar','zbNative.dll') {
    $from = Join-Path $libs $f; $to = Join-Path $paths.Game $f
    if (-not (Test-Path $from)) { Write-Bad "Arquivo $f não encontrado em $libs"; return }
    if ((Test-Path $to) -and ((Get-FileHash $to).Hash -eq (Get-FileHash $from).Hash)) { Write-Ok "$f já atualizado"; continue }
    try { Copy-Item -LiteralPath $from -Destination $to -Force; Write-Ok "$f copiado para a pasta do jogo" }
    catch { Write-Bad "Sem permissão para copiar $f para $($paths.Game). Rode o ModpackCoop.bat como administrador só para este passo."; return }
  }
  $json = Join-Path $paths.Game 'ProjectZomboid64.json'
  $txt = Get-Content -LiteralPath $json -Raw
  if ($txt -match 'agentlib:zbNative') { Write-Ok 'ProjectZomboid64.json já tem -agentlib:zbNative'; return }
  Copy-Item -LiteralPath $json -Destination "$json.modpackcoop-backup-$(Stamp)"
  $new = [regex]::Replace($txt, '"vmArgs"\s*:\s*\[', '"vmArgs" : [ "-agentlib:zbNative",', 1)
  [IO.File]::WriteAllText($json, $new, (New-Object Text.UTF8Encoding $false))
  Write-Ok 'ProjectZomboid64.json: -agentlib:zbNative adicionado (backup .modpackcoop-backup-*)'
  Write-Host '  No 1º início o ZombieBuddy pergunta se pode carregar cada mod Java: responda SIM e "lembrar" (são ~10).'
}

# ---------- 1. Instalar / Atualizar ----------
function Get-MissingItems($paths) {
  @($Manifest.workshop_items | Where-Object { -not (Find-WorkshopItem $paths $_) })
}
function Write-LinksPage {
  $html = Join-Path $Root 'links_workshop.html'
  $rows = foreach ($m in $Manifest.mods) {
    if ($m.workshop_id) { "<li><a href=""steam://url/CommunityFilePage/$($m.workshop_id)"">$([Net.WebUtility]::HtmlEncode($m.title))</a> (<a href=""https://steamcommunity.com/sharedfiles/filedetails/?id=$($m.workshop_id)"">web</a>)</li>" }
  }
  $body = "<html><meta charset='utf-8'><body><h2>ModpackCoop $($Manifest.version) - mods da Workshop</h2><p>Clique em cada um e use Inscrever-se. Itens repetidos são do mesmo pacote.</p><ol>$($rows -join '')</ol></body></html>"
  [IO.File]::WriteAllText($html, $body, (New-Object Text.UTF8Encoding $false))
  return $html
}
function Invoke-Install {
  Write-Title 'Instalar / Atualizar mods'
  $p = Get-Paths
  if (-not $p.Steam) { throw 'Steam não encontrada.' }
  if (-not $p.Game)  { throw 'Project Zomboid não encontrado em nenhuma biblioteca Steam. Instale o jogo pela Steam primeiro.' }
  Write-Ok "Jogo: $($p.Game)"
  $missing = Get-MissingItems $p
  Write-Host "  Itens da Workshop no manifesto: $($Manifest.workshop_items.Count); faltando: $($missing.Count)"
  if ($missing.Count -eq 0) {
    Write-Ok 'Todos os itens já estão baixados. A Steam atualiza os mods sozinha ao abrir o jogo.'
    Install-ZombieBuddy $p
    return
  }
  if ($Manifest.PSObject.Properties.Name -contains 'steam_collection_id' -and $Manifest.steam_collection_id) {
    Write-Host '  Abrindo a coleção na Steam: clique em "Inscrever-se em todos".'
    Start-Process "steam://url/CommunityFilePage/$($Manifest.steam_collection_id)"
  } else {
    $html = Write-LinksPage
    Write-Host "  Sem coleção Steam no manifesto. Vou abrir na Steam a página de cada item que falta, em grupos de 10."
    Write-Host "  Em cada página clique em INSCREVER-SE. (Lista completa também em: $html)"
    $i = 0
    foreach ($id in $missing) {
      Start-Process "steam://url/CommunityFilePage/$id"; Start-Sleep -Milliseconds 1500; $i++
      if ($i % 10 -eq 0 -and $i -lt $missing.Count) { Read-Host "  $i de $($missing.Count) abertos. Enter para os próximos" | Out-Null }
    }
  }
  Write-Host ''
  Write-Host '  Depois de se inscrever, deixe a Steam baixar (Biblioteca > Downloads) e rode esta opção de novo'
  Write-Host '  (ela instala o ZombieBuddy quando ele estiver baixado) e depois "Verificar".'
  Install-ZombieBuddy $p
}

# ---------- 2. Verificar ----------
function Get-InstalledModIds($paths) {
  $ids = @{}
  foreach ($w in $paths.Workshop) {
    foreach ($wid in $Manifest.workshop_items) {
      $d = Join-Path $w $wid
      if (-not (Test-Path $d)) { continue }
      foreach ($f in Get-ChildItem -LiteralPath $d -Recurse -Filter 'mod.info' -ErrorAction SilentlyContinue) {
        foreach ($l in Get-Content -LiteralPath $f.FullName -ErrorAction SilentlyContinue) {
          if ($l -match '^\s*id\s*=\s*(.+?)\s*$') { $ids[$Matches[1]] = $wid }
        }
      }
    }
  }
  return $ids
}
function Invoke-Verify([switch]$Quiet) {
  Write-Title "Verificar instalação (ModpackCoop $($Manifest.version), jogo $($Manifest.game_build))"
  $p = Get-Paths; $problems = 0
  if ($p.Steam) { Write-Ok "Steam: $($p.Steam)" } else { Write-Bad 'Steam não encontrada'; $problems++ }
  if ($p.Game)  { Write-Ok "Jogo: $($p.Game)" } else { Write-Bad 'Project Zomboid não encontrado'; $problems++ }
  if (Test-Path $Zomboid) { Write-Ok "Pasta do usuário: $Zomboid" } else { Write-Bad "Pasta $Zomboid não existe: abra o jogo uma vez"; $problems++ }
  $missing = Get-MissingItems $p
  if ($missing.Count) { Write-Bad "Faltam $($missing.Count) itens da Workshop: $($missing -join ', ')"; $problems++ } else { Write-Ok "$($Manifest.workshop_items.Count) itens da Workshop presentes" }
  $ids = Get-InstalledModIds $p
  $localIds = @(Get-LocalMods | ForEach-Object { $_.id })
  foreach ($m in Get-LocalMods) {
    if (Test-LocalMod $m) { Write-Ok "Mod local $($m.id) instalado e atualizado" } else { Write-Bad "Mod local $($m.id) ausente ou desatualizado: rode a opção 3 (ou 4 no host)"; $problems++ }
  }
  $noid = @($Manifest.mods | Where-Object { $localIds -notcontains $_.id -and -not $ids.ContainsKey($_.id) } | ForEach-Object { $_.id })
  if ($noid.Count) { Write-Bad "Mods do manifesto sem mod.info encontrado: $($noid -join ', ')"; $problems++ } else { Write-Ok "$($Manifest.mods.Count) mods encontrados pelo ID" }
  $dt = Join-Path $Zomboid 'mods\default.txt'
  if (Test-Path $dt) {
    $active = @(Get-Content $dt | Where-Object { $_ -match '^\s*mod\s*=\s*(.+?),?\s*$' } | ForEach-Object { ($_ -replace '^\s*mod\s*=\s*','').TrimEnd(',',' ') })
    $want = @($Manifest.mods | ForEach-Object { $_.id })
    if (($active -join ';') -eq ($want -join ';')) { Write-Ok 'mods\default.txt igual ao manifesto (Java mods do ZombieBuddy vão carregar)' }
    else { Write-Warn2 'mods\default.txt diferente do manifesto: rode "Configurar como Jogador"'; $problems++ }
  } else { Write-Warn2 'mods\default.txt não existe: rode "Configurar como Jogador"'; $problems++ }
  if ($p.Game) {
    $json = Join-Path $p.Game 'ProjectZomboid64.json'
    if (Test-Path $json) {
      $j = Get-Content $json -Raw
      $zbOk = ($j -match 'agentlib:zbNative') -and (Test-Path (Join-Path $p.Game 'zbNative.dll')) -and (Test-Path (Join-Path $p.Game 'ZombieBuddy.jar'))
      if ($zbOk) { Write-Ok 'ZombieBuddy instalado (zbNative.dll + ZombieBuddy.jar + -agentlib:zbNative)' } else { Write-Bad 'ZombieBuddy não instalado na pasta do jogo: rode "Instalar / Atualizar"'; $problems++ }
      if ($j -match 'Shenandoah') { Write-Ok 'Coletor de memória Shenandoah ativo (Viewpoint)' }
      if ($j -match '-Xmx(\d+)([mMgG])') { Write-Host "  Memória máxima do jogo: -Xmx$($Matches[1])$($Matches[2])" }
    }
  }
  Write-Host ''
  if ($problems) { Write-Bad "$problems problema(s). Veja acima." } else { Write-Ok 'Tudo certo.' }
  return $problems
}

# ---------- 3. Configurar como Jogador ----------
function Write-DefaultMods {
  $dt = Join-Path $Zomboid 'mods\default.txt'
  New-Item -ItemType Directory -Force -Path (Split-Path $dt) | Out-Null
  Backup-Files @($dt) 'jogador' | Out-Null
  $lines = @('VERSION = 1,', '', 'mods', '{')
  $lines += ($Manifest.mods | ForEach-Object { "    mod = $($_.id)," })
  $lines += @('}', '', 'maps', '{', '}', '')
  [IO.File]::WriteAllText($dt, ($lines -join "`r`n"), (New-Object Text.UTF8Encoding $false))
  Write-Ok "mods\default.txt escrito com $($Manifest.mods.Count) mods"
}
# Mods locais (não são da Workshop): vêm na pasta local_mods do zip e são copiados para Zomboid\mods.
function Get-LocalMods { @($Manifest.mods | Where-Object { $_.PSObject.Properties.Name -contains 'local' -and $_.local }) }
function Test-LocalMod($m) {
  $src = Join-Path $Root $m.local; $dst = Join-Path $Zomboid "mods\$($m.id)"
  if (-not (Test-Path -LiteralPath $dst)) { return $false }
  foreach ($f in Get-ChildItem -LiteralPath $src -Recurse -File) {
    $rel = $f.FullName.Substring($src.Length).TrimStart('\','/')
    $d = Join-Path $dst $rel
    if (-not (Test-Path -LiteralPath $d)) { return $false }
    if ((Get-FileHash -LiteralPath $f.FullName).Hash -ne (Get-FileHash -LiteralPath $d).Hash) { return $false }
  }
  return $true
}
function Install-LocalMods {
  foreach ($m in Get-LocalMods) {
    $src = Join-Path $Root $m.local; $dst = Join-Path $Zomboid "mods\$($m.id)"
    if (-not (Test-Path -LiteralPath $src)) { Write-Bad "Mod local $($m.id): pasta $src não existe no ModpackCoop"; continue }
    if (Test-LocalMod $m) { Write-Ok "Mod local $($m.id) já instalado (igual ao do ModpackCoop)"; continue }
    if (Test-Path -LiteralPath $dst) {
      $bk = Join-Path $BackupDir "$(Stamp)_modlocal_$($m.id)"
      New-Item -ItemType Directory -Force -Path $bk | Out-Null
      Copy-Item -LiteralPath $dst -Destination $bk -Recurse -Force
      Remove-Item -LiteralPath $dst -Recurse -Force
    }
    New-Item -ItemType Directory -Force -Path (Split-Path $dst) | Out-Null
    Copy-Item -LiteralPath $src -Destination $dst -Recurse -Force
    Write-Ok "Mod local $($m.id) instalado em $dst"
  }
}
# Corrige conflitos de tecla do Gunworks (ver MOD_CONFIGURATION.md). Só troca se ainda estiver no padrão do mod.
$KeyFixes = @(
  @{ opt = 'Gunworks|Gunworks_SwitchFirerate'; key = 'Gunworks: Cycle fire mode';       from = 20; to = 65 },  # T -> F7
  @{ opt = 'Gunworks|Gunworks_OpenLoaderUI';   key = 'Gunworks: Open weapon loader UI'; from = 24; to = 88 }   # O -> F12
)
function Set-ModKeybinds {
  $mo = Join-Path $Zomboid 'Lua\ModOptions.ini'
  $kb = Join-Path $Zomboid 'Lua\keysB42.ini'
  if (-not (Test-Path $mo) -or -not (Test-Path $kb)) {
    Write-Warn2 'Teclas: abra o jogo uma vez (até o menu), feche e rode esta opção de novo para corrigir as teclas do Gunworks.'
    return
  }
  $enc = New-Object Text.UTF8Encoding $false
  $moT = [IO.File]::ReadAllText($mo); $kbT = [IO.File]::ReadAllText($kb); $n = 0
  $moOld = $moT; $kbOld = $kbT
  foreach ($f in $KeyFixes) {
    $p1 = '(?m)^(keybind\|' + [regex]::Escape($f.opt) + '\|)' + $f.from + '(\r?)$'
    if ($moT -match $p1) { $moT = [regex]::Replace($moT, $p1, '${1}' + $f.to + '${2}'); $n++ }
    $p2 = '(?m)^(' + [regex]::Escape($f.key) + '=key:)' + $f.from + '(\r?)$'
    if ($kbT -match $p2) { $kbT = [regex]::Replace($kbT, $p2, '${1}' + $f.to + '${2}') }
  }
  if ($moT -ne $moOld -or $kbT -ne $kbOld) {
    Backup-Files @($mo, $kb) 'teclas' | Out-Null
    [IO.File]::WriteAllText($mo, $moT, $enc); [IO.File]::WriteAllText($kb, $kbT, $enc)
  }
  if ($n) { Write-Ok "Teclas do Gunworks ajustadas: modo de disparo = F7, carregador = F12 ($n alteração(ões))" }
  else { Write-Ok 'Teclas do Gunworks já ajustadas (ou mudadas por você); nada alterado' }
}
function Invoke-ConfigurePlayer {
  Write-Title 'Configurar como Jogador'
  Assert-GameClosed
  Install-LocalMods
  Write-DefaultMods
  Set-ModKeybinds
  Write-Host '  Pronto. Para entrar: Steam > amigo > Entrar no jogo, ou no menu do PZ: Multijogador > IP do host, porta 16261.'
}

# ---------- Trava de Host (evita dois mundos divergentes) ----------
function Get-WorldDir { Join-Path $Zomboid "Saves\Multiplayer\$World" }
function Read-Lock {
  $f = Join-Path (Get-WorldDir) $LockName
  if (Test-Path $f) { return (Get-Content $f -Raw -Encoding UTF8 | ConvertFrom-Json) }
  return $null
}
function Write-Lock($holder, $generation, $note) {
  $f = Join-Path (Get-WorldDir) $LockName
  $o = [ordered]@{ holder = $holder; generation = [int]$generation; updated = (Get-Date).ToString('s'); note = $note; modpack_version = $Manifest.version }
  [IO.File]::WriteAllText($f, ($o | ConvertTo-Json), (New-Object Text.UTF8Encoding $false))
}
function Show-Lock {
  $l = Read-Lock
  if (-not $l) { Write-Host '  Trava: nenhuma (mundo sem dono registrado)'; return }
  Write-Host "  Trava: dono = $($l.holder) | geração $($l.generation) | $($l.updated) | $($l.note)"
}

# ---------- 4. Configurar como Host ----------
function Invoke-ConfigureHost {
  Write-Title 'Configurar como Host'
  Assert-GameClosed
  $wd = Get-WorldDir
  if (Test-Path $wd) {
    $l = Read-Lock
    if ($l -and $l.holder -ne $env:COMPUTERNAME) {
      Write-Bad "Este mundo está marcado como hospedado por '$($l.holder)' ($($l.note))."
      Write-Host '  Hospedar aqui criaria uma versão paralela do mundo. Peça o backup mais recente e use "Importar backup".'
      if ((Read-Host '  Para assumir mesmo assim digite ASSUMIR') -ne 'ASSUMIR') { Write-Host '  Cancelado.'; return }
    }
  }
  $srv = Join-Path $Zomboid 'Server'
  New-Item -ItemType Directory -Force -Path $srv, (Join-Path $Zomboid 'Lua') | Out-Null
  $targets = @('.ini','_SandboxVars.lua','_spawnregions.lua','_spawnpoints.lua') | ForEach-Object { Join-Path $srv "$World$_" }
  $hostIni = Join-Path $Zomboid 'Lua\host.ini'
  Backup-Files ($targets + $hostIni + (Join-Path $Zomboid 'mods\default.txt')) 'host' | Out-Null
  # Mundo já existe: os arquivos do servidor são DELE (ResetID/ServerPlayerID e sandbox do mundo).
  # Sobrescrever com o modelo mudaria o ResetID e o jogo pediria personagem nova. Só copia o que faltar.
  $worldExists = Test-Path $wd
  $copied = 0
  foreach ($t in $targets) {
    if ($worldExists -and (Test-Path -LiteralPath $t)) { continue }
    $suffix = (Split-Path $t -Leaf).Substring($World.Length)   # .ini, _SandboxVars.lua, ...
    Copy-Item -LiteralPath (Join-Path $Root "host_templates\modpack_coop$suffix") -Destination $t -Force; $copied++
  }
  if ($worldExists) {
    Write-Ok "Mundo existente: configuração do servidor mantida ($copied arquivo(s) que faltavam copiados do modelo)"
    # Só a lista de mods acompanha o modelo (atualização de versão); o resto do .ini do mundo não muda.
    $ini = $targets[0]
    $tplIni = [IO.File]::ReadAllText((Join-Path $Root 'host_templates\modpack_coop.ini'))
    $cur = [IO.File]::ReadAllText($ini); $new = $cur
    foreach ($k in 'Mods','WorkshopItems') {
      $line = [regex]::Match($tplIni, "(?m)^$k=[^\r\n]*").Value
      if ($line) { $new = [regex]::Replace($new, "(?m)^$k=[^\r\n]*", $line.Replace('$', '$$')) }
    }
    if ($new -ne $cur) { [IO.File]::WriteAllText($ini, $new, (New-Object Text.UTF8Encoding $false)); Write-Ok 'Lista de mods do servidor (Mods= e WorkshopItems=) atualizada para esta versão' }
    else { Write-Ok 'Lista de mods do servidor já é a desta versão' }
  }
  else { Write-Ok "Configuração do servidor (mundo novo) copiada para $srv" }
  # memória do servidor: 6 GB com >= 20 GB de RAM (VM do host, 22 GB), 4 GB com >= 16 GB, senão 3 GB
  $ramGB = [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB)
  $mem = if ($ramGB -ge 20) { 6144 } elseif ($ramGB -ge 16) { 4096 } else { 3072 }
  $h = @{}
  if (Test-Path $hostIni) { foreach ($l in Get-Content $hostIni) { if ($l -match '^(\w+)=(.*)$') { $h[$Matches[1]] = $Matches[2] } } }
  $h['servername'] = $World; $h['memory'] = "$mem"
  [IO.File]::WriteAllText($hostIni, (($h.Keys | Sort-Object | ForEach-Object { "$_=$($h[$_])" }) -join "`r`n") + "`r`n", (New-Object Text.UTF8Encoding $false))
  Write-Ok "Lua\host.ini: servername=$World, memória do servidor=$mem MB (RAM do PC: $ramGB GB)"
  Install-LocalMods
  Write-DefaultMods
  Set-ModKeybinds
  if (Test-Path $wd) { $l = Read-Lock; $g = if ($l) { $l.generation } else { 1 }; Write-Lock $env:COMPUTERNAME $g 'hospedando aqui' ; Show-Lock }
  Write-Host ''
  Write-Host "  Agora: abra o PZ > HOSPEDAR > Nome do servidor = $World > COMEÇAR."
  Write-Host '  Convide o amigo pela Steam (Shift+Tab > amigo > Convidar) ou passe seu IP e a porta 16261.'
}

# ---------- 5. Preset gráfico ----------
function Invoke-Preset {
  Write-Title 'Preset gráfico (Viewpoint)'
  Write-Host '  1) Desempenho  - mais FPS; visual mais simples (modo Vanilla do Viewpoint)'
  Write-Host '  2) Equilibrado - recomendado (o que foi testado: ~38-50 FPS na VM do host)'
  Write-Host '  3) Qualidade   - mais bonito; FPS menor'
  $c = Read-Host '  Escolha'
  $name = @{ '1' = 'desempenho'; '2' = 'equilibrado'; '3' = 'qualidade' }[$c]
  if (-not $name) { Write-Host '  Cancelado.'; return }
  Assert-GameClosed
  & (Join-Path $PSScriptRoot 'Apply-GraphicsPreset.ps1') -Preset $name -ZomboidDir $Zomboid
}

# ---------- 6. Diagnosticar ----------
function Invoke-Diagnose {
  Write-Title 'Diagnóstico'
  $out = Join-Path $Root "diagnostico_$($env:COMPUTERNAME)_$(Stamp).txt"
  Start-Transcript -Path $out -Force | Out-Null
  try {
    $os = Get-CimInstance Win32_OperatingSystem; $cs = Get-CimInstance Win32_ComputerSystem
    $cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
    $gpus = Get-CimInstance Win32_VideoController
    Write-Host "  Windows: $($os.Caption) $($os.Version)"
    Write-Host "  CPU: $($cpu.Name) ($($cpu.NumberOfCores) núcleos / $($cpu.NumberOfLogicalProcessors) threads)"
    Write-Host ("  RAM: {0:N1} GB total, {1:N1} GB livre" -f ($cs.TotalPhysicalMemory/1GB), ($os.FreePhysicalMemory/1MB))
    foreach ($g in $gpus) { Write-Host "  GPU: $($g.Name) driver $($g.DriverVersion) $($g.CurrentHorizontalResolution)x$($g.CurrentVerticalResolution)" }
    Write-Host "  ModpackCoop: $($Manifest.version) (jogo esperado $($Manifest.game_build))"
    Invoke-Verify | Out-Null
    $p = Get-Paths
    $ram = $cs.TotalPhysicalMemory/1GB
    if ($ram -lt 12) { Write-Warn2 'Menos de 12 GB de RAM: use o preset Desempenho e NÃO hospede (deixe o outro hospedar).' }
    elseif ($ram -lt 16) { Write-Warn2 'Entre 12 e 16 GB de RAM: hospedar funciona com memória do servidor 3 GB; feche o navegador.' }
    Show-Lock
    $vp = Join-Path $Zomboid 'viewpoint-live.properties'
    if (Test-Path $vp) { Write-Host ('  Viewpoint: ' + ((Get-Content $vp | Where-Object { $_ -match '^(graphics\.preset|packPreset\.default|graphics\.mode)=' }) -join ' | ')) }
    foreach ($log in 'console.txt','coop-console.txt') {
      $f = Join-Path $Zomboid $log
      if (-not (Test-Path $f)) { continue }
      $txt = Get-Content $f -Tail 20000
      Write-Host "  $log ($((Get-Item $f).LastWriteTime)): $(@($txt | Where-Object { $_ -like 'ERROR*' }).Count) linhas ERROR"
      $txt | Where-Object { $_ -match 'checksum|Checksum|kicked|Kicked|OutOfMemory|disconnect' } | Select-Object -Last 8 | ForEach-Object { Write-Host "    $($_.Substring(0, [Math]::Min(180, $_.Length)))" }
      $fps = @($txt | Where-Object { $_ -match 'FPS[^0-9]{0,6}([0-9]+(\.[0-9]+)?)' } | Select-Object -Last 1)
      if ($fps) { Write-Host "    último FPS registrado: $($fps[0].Substring(0,[Math]::Min(160,$fps[0].Length)))" }
    }
  } finally { Stop-Transcript | Out-Null }
  Write-Ok "Relatório salvo em $out (mande este arquivo se precisar de ajuda)"
}

# ---------- 7. Exportar backup do mundo ----------
function Get-WorldItems {
  @(
    (Join-Path $Zomboid "Saves\Multiplayer\$World"),
    (Join-Path $Zomboid "Saves\Multiplayer\${World}_player"),
    (Join-Path $Zomboid "db\$World.db")
  ) + (@('.ini','_SandboxVars.lua','_spawnregions.lua','_spawnpoints.lua') | ForEach-Object { Join-Path $Zomboid "Server\$World$_" })
}
function Invoke-Export {
  Write-Title 'Exportar backup do mundo'
  Assert-GameClosed
  $wd = Get-WorldDir
  if (-not (Test-Path $wd)) { throw "Não existe mundo $World neste PC." }
  Show-Lock
  $handover = (Read-Host '  É para PASSAR O HOST para o outro jogador? (S/N)') -match '^[sS]'
  $l = Read-Lock; $gen = if ($l) { [int]$l.generation } else { 1 }
  if ($handover) { $gen++; Write-Lock '' $gen "entregue por $($env:COMPUTERNAME) em $((Get-Date).ToString('g'))" }
  $stage = Join-Path $env:TEMP "mpc_export_$(Stamp)"
  New-Item -ItemType Directory -Force -Path $stage | Out-Null
  foreach ($i in Get-WorldItems) {
    if (Test-Path -LiteralPath $i) {
      $rel = $i.Substring($Zomboid.Length).TrimStart('\'); $t = Join-Path $stage $rel
      New-Item -ItemType Directory -Force -Path (Split-Path $t) | Out-Null
      Copy-Item -LiteralPath $i -Destination $t -Recurse -Force
    }
  }
  New-Item -ItemType Directory -Force -Path $BackupDir | Out-Null
  $zip = Join-Path $BackupDir "mundo_${World}_g${gen}_$($env:COMPUTERNAME)_$(Stamp).zip"
  Compress-Archive -Path (Join-Path $stage '*') -DestinationPath $zip -CompressionLevel Optimal
  Remove-Item -LiteralPath $stage -Recurse -Force
  if ($handover) {
    Write-Lock "(entregue)" $gen "entregue em $((Get-Date).ToString('g')); não hospede aqui até importar de volta"
    Write-Ok 'Mundo marcado como ENTREGUE neste PC: o launcher vai avisar se você tentar hospedar aqui.'
  }
  Write-Ok ("Backup: $zip ({0:N1} MB)" -f ((Get-Item $zip).Length/1MB))
  if ($handover) { Write-Host '  Envie este .zip para o outro jogador (Drive, Discord etc.). Ele usa "Importar backup".' }
  Start-Process explorer.exe "/select,`"$zip`""
}

# ---------- 8. Importar backup do mundo ----------
function Invoke-Import {
  Write-Title 'Importar backup do mundo'
  Assert-GameClosed
  $zip = (Read-Host '  Caminho do .zip (pode arrastar o arquivo para esta janela)').Trim('"',' ')
  if (-not (Test-Path -LiteralPath $zip)) { throw 'Arquivo não encontrado.' }
  $stage = Join-Path $env:TEMP "mpc_import_$(Stamp)"
  Expand-Archive -LiteralPath $zip -DestinationPath $stage
  $inWorld = Join-Path $stage "Saves\Multiplayer\$World"
  if (-not (Test-Path $inWorld)) { Remove-Item $stage -Recurse -Force; throw "Este zip não contém Saves\Multiplayer\$World." }
  $inLock = $null; $lf = Join-Path $inWorld $LockName
  if (Test-Path $lf) { $inLock = Get-Content $lf -Raw -Encoding UTF8 | ConvertFrom-Json }
  $local = Read-Lock
  $inGen = if ($inLock) { [int]$inLock.generation } else { 0 }
  $locGen = if ($local) { [int]$local.generation } else { 0 }
  Write-Host "  Backup: geração $inGen ($(if ($inLock) { $inLock.note }))"
  if (Test-Path (Get-WorldDir)) {
    Write-Host "  Mundo local: geração $locGen ($(if ($local) { $local.note } else { 'sem trava' }))"
    if ($locGen -gt $inGen -or ($local -and $local.holder -eq $env:COMPUTERNAME)) {
      Write-Bad 'O mundo LOCAL parece mais novo ou está sendo hospedado aqui. Importar vai substituí-lo.'
    }
    Write-Host '  O mundo local será guardado num backup antes de ser substituído.'
  }
  if ((Read-Host '  Digite SIM para importar') -ne 'SIM') { Remove-Item $stage -Recurse -Force; Write-Host '  Cancelado.'; return }
  if (Test-Path (Get-WorldDir)) {
    New-Item -ItemType Directory -Force -Path $BackupDir | Out-Null
    $safety = Join-Path $BackupDir "antes_de_importar_$(Stamp).zip"
    $existing = @(Get-WorldItems | Where-Object { Test-Path -LiteralPath $_ })
    Compress-Archive -LiteralPath $existing -DestinationPath $safety
    Write-Ok "Mundo local guardado em $safety"
    foreach ($i in Get-WorldItems) { if (Test-Path -LiteralPath $i) { Remove-Item -LiteralPath $i -Recurse -Force } }
  }
  Copy-Item -Path (Join-Path $stage '*') -Destination $Zomboid -Recurse -Force
  Remove-Item $stage -Recurse -Force
  Write-Lock $env:COMPUTERNAME ([Math]::Max(1, [Math]::Max($inGen, $locGen))) "importado em $((Get-Date).ToString('g'))"
  Write-Ok 'Mundo importado. Este PC agora é o Host. Rode "Configurar como Host" se ainda não rodou aqui.'
}

# ---------- 9. Restaurar configs ----------
function Invoke-Restore {
  Write-Title 'Restaurar configurações'
  Assert-GameClosed
  $sets = @(Get-ChildItem -LiteralPath $BackupDir -Directory -Filter 'configs_*' -ErrorAction SilentlyContinue | Sort-Object Name -Descending)
  if (-not $sets) { Write-Host '  Nenhum backup de configuração feito pelo launcher ainda.'; return }
  for ($i = 0; $i -lt [Math]::Min(15, $sets.Count); $i++) {
    $files = (Get-ChildItem $sets[$i].FullName -Recurse -File | ForEach-Object { $_.FullName.Substring($sets[$i].FullName.Length + 1) }) -join ', '
    Write-Host "  $($i+1)) $($sets[$i].Name): $files"
  }
  $c = Read-Host '  Número do backup (Enter cancela)'
  if (-not ($c -match '^\d+$') -or [int]$c -lt 1 -or [int]$c -gt $sets.Count) { Write-Host '  Cancelado.'; return }
  $src = $sets[[int]$c - 1].FullName
  $cur = Get-ChildItem $src -Recurse -File | ForEach-Object { Join-Path $Zomboid $_.FullName.Substring($src.Length + 1) }
  Backup-Files @($cur) 'antes_restaurar' | Out-Null
  Copy-Item -Path (Join-Path $src '*') -Destination $Zomboid -Recurse -Force
  Write-Ok "Restaurado de $src (mundos não são tocados por esta opção)"
}

# ---------- A. Atualizar o próprio ModpackCoop (Releases do GitHub) ----------
$UpdateRepo = 'HeyLokii/zomboid-modpack-coop'
function Invoke-SelfUpdate {
  Write-Title 'Atualizar o ModpackCoop'
  if (Test-Path -LiteralPath (Join-Path $Root '.git')) { Write-Warn2 'Esta pasta é um clone do git: use "git pull" em vez desta opção.'; return }
  [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
  $hdr = @{ 'User-Agent' = 'ModpackCoop-updater' }
  try { $rel = Invoke-RestMethod -Uri "https://api.github.com/repos/$UpdateRepo/releases/latest" -Headers $hdr -UseBasicParsing }
  catch { Write-Bad "Não consegui falar com o GitHub: $($_.Exception.Message)"; return }
  $new = ([string]$rel.tag_name).TrimStart('v')
  Write-Host "  Instalada: $($Manifest.version)   |   Mais nova no GitHub: $new"
  $nv = $null
  if (-not [version]::TryParse($new, [ref]$nv)) { Write-Bad "Versão estranha no GitHub: '$($rel.tag_name)'"; return }
  if ($nv -le [version]$Manifest.version) { Write-Ok 'Você já está na versão mais nova.'; return }
  $asset = @($rel.assets | Where-Object { $_.name -eq "ModpackCoop-v$new.zip" }) | Select-Object -First 1
  if (-not $asset) { Write-Bad "A versão $new não tem o arquivo ModpackCoop-v$new.zip."; return }
  $url = [string]$asset.browser_download_url
  if ($url -notlike "https://github.com/$UpdateRepo/releases/download/*") { Write-Bad "Endereço de download inesperado ($url): cancelado."; return }
  if (Test-GameRunning) { Write-Warn2 'O jogo está aberto. Pode atualizar, mas feche o jogo antes de rodar 3/4 depois.' }
  if ((Read-Host "  Baixar e instalar a versão $new? (S/N)") -notmatch '^\s*[sS]') { Write-Host '  Cancelado.'; return }
  $tmp = Join-Path $env:TEMP "ModpackCoop_update_$(Stamp)"
  New-Item -ItemType Directory -Force -Path $tmp | Out-Null
  $backedUp = $null
  try {
    $zip = Join-Path $tmp "ModpackCoop-v$new.zip"
    Invoke-WebRequest -Uri $url -OutFile $zip -Headers $hdr -UseBasicParsing
    Expand-Archive -LiteralPath $zip -DestinationPath (Join-Path $tmp 'x') -Force
    $src = Join-Path $tmp 'x\ModpackCoop'
    $mf = Join-Path $src 'manifest\modpack_manifest.json'
    if (-not (Test-Path -LiteralPath $mf) -or -not (Test-Path -LiteralPath (Join-Path $src 'scripts\ModpackCoop.ps1'))) { throw 'o zip baixado não parece ser do ModpackCoop' }
    $nm = Get-Content -LiteralPath $mf -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($nm.version -ne $new) { throw "o zip diz versão $($nm.version), esperado $new" }
    $bk = Join-Path $BackupDir "$(Stamp)_antes_atualizar_v$($Manifest.version)"
    New-Item -ItemType Directory -Force -Path $bk | Out-Null
    Get-ChildItem -LiteralPath $Root -Force | Where-Object { $_.Name -notin '_backups','dist' } | Copy-Item -Destination $bk -Recurse -Force
    $backedUp = $bk
    Write-Ok "Backup da versão $($Manifest.version) em $bk"
    Copy-Item -Path (Join-Path $src '*') -Destination $Root -Recurse -Force
    Write-Ok "ModpackCoop atualizado para a versão $new"
  } catch {
    Write-Bad "Falhou: $($_.Exception.Message)"
    if ($backedUp) { Write-Host "  Se algo ficou pela metade, copie de volta o conteúdo de $backedUp" } else { Write-Host '  Nada foi alterado.' }
    return
  } finally { Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue }
  Write-Host ''
  Write-Host '  Agora: FECHE esta janela, abra o ModpackCoop.bat de novo e, com o jogo fechado,'
  Write-Host '  rode 3 (ou 4 se você hospeda) e depois 2. O que mudou está no CHANGELOG.md.'
  Read-Host '  Enter para fechar' | Out-Null
  exit 0
}

# ---------- Menu ----------
$actions = [ordered]@{
  'A' = @('Atualizar o ModpackCoop (baixa a versão nova do GitHub)', { Invoke-SelfUpdate })
  '1' = @('Instalar / Atualizar mods (Steam Workshop)', { Invoke-Install })
  '2' = @('Verificar instalação', { Invoke-Verify | Out-Null })
  '3' = @('Configurar como Jogador (vai entrar no jogo do outro)', { Invoke-ConfigurePlayer })
  '4' = @('Configurar como Host (vai hospedar o mundo)', { Invoke-ConfigureHost })
  '5' = @('Escolher preset gráfico', { Invoke-Preset })
  '6' = @('Diagnosticar (gera relatório .txt)', { Invoke-Diagnose })
  '7' = @('Exportar backup do mundo / passar o Host', { Invoke-Export })
  '8' = @('Importar backup do mundo / receber o Host', { Invoke-Import })
  '9' = @('Restaurar configurações anteriores', { Invoke-Restore })
}
if ($Action) {
  & $actions[$Action][1]; exit
}
while ($true) {
  Clear-Host
  Write-Host "ModpackCoop $($Manifest.version)  |  Project Zomboid $($Manifest.game_build)  |  $env:COMPUTERNAME" -ForegroundColor Cyan
  if (Test-GameRunning) { Write-Host '  (o jogo está aberto: feche-o antes de configurar)' -ForegroundColor Yellow }
  Write-Host ''
  foreach ($k in $actions.Keys) { Write-Host "  $k) $($actions[$k][0])" }
  Write-Host '  0) Sair'
  $c = ([string](Read-Host "`nOpção")).Trim().ToUpper()
  if ($c -eq '0') { break }
  if (-not $actions.Contains($c)) { continue }
  try { & $actions[$c][1] } catch { Write-Bad $_.Exception.Message }
  Pause-Key
}
