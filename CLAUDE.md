# CLAUDE.md — notas para manutenção do ModpackCoop

Contexto para quem (pessoa ou IA) for mexer neste modpack. Documentação de uso: `README.md`.

## Regras do dono do projeto (não quebrar)

- Não apagar mundos salvos. Não desinstalar nem baixar tudo de novo. Não ativar mods em massa.
- Não alterar arquivos originais do jogo sem necessidade. Não alterar arquivos de mods da Workshop para driblar versão.
- Não baixar nem executar scripts de fontes não confiáveis. Mods só pela Steam Workshop.
- **Backup antes de modificar qualquer arquivo.**
- **`DoLuaChecksum` fica `true`.** Desligar não é solução para erro de checksum.
- Não dizer que algo está resolvido sem validar em multiplayer.
- Documentação em português do Brasil; cada mudança com motivo e como desfazer (`CHANGELOG.md`).
- Prioridade: estabilidade > desempenho > jogabilidade > quantidade de mods.

## Caminhos

| O quê | Onde |
|---|---|
| Pasta do usuário do jogo | `%USERPROFILE%\Zomboid` |
| Jogo | `C:\Program Files (x86)\Steam\steamapps\common\ProjectZomboid` |
| Mods da Workshop | `...\steamapps\workshop\content\108600\<id>\mods\<pasta>\` (B42: `42\` ou `common\` + `mod.info`) |
| Config do servidor | `Zomboid\Server\<server_name>.ini`, `_SandboxVars.lua`, `_spawnregions.lua`, `_spawnpoints.lua` (`server_name` no manifesto; v1.1.0 = `modpack_coop2`). Modelos: `host_templates/modpack_coop*` |
| Mundo | `Zomboid\Saves\Multiplayer\<server_name>` (+ `_player`), `Zomboid\db\<server_name>.db`. O mundo antigo `modpack_coop` (v1.0.0) fica guardado; não apagar |
| Mundo de referência (não mexer) | `Zomboid\Saves\Multiplayer\teste_mp`, `Zomboid\Server\teste_mp.ini` |
| Hospedar (nome, memória) | `Zomboid\Lua\host.ini` |
| Lista de mods do cliente | `Zomboid\mods\default.txt` (o ZombieBuddy lê daqui quais mods Java carregar) |
| Opções de mods | `Zomboid\Lua\ModOptions.ini` (`keybind\|ModId\|opção\|códigoLWJGL`, `tickbox\|…`, `slider\|…`) |
| Teclas | `Zomboid\Lua\keysB42.ini` (`Nome da ação=key:N`, códigos LWJGL) |
| Viewpoint | `Zomboid\viewpoint-live.properties` (preset, teclas `keys.*`) |
| ZombieBuddy | `ZombieBuddy.jar` + `zbNative.dll` na pasta do jogo, `-agentlib:zbNative` em `ProjectZomboid64.json`; aprovações em `%USERPROFILE%\.zombie_buddy\mod_approvals.json` |
| Logs | `Zomboid\console.txt` (cliente), `Zomboid\coop-console.txt` (servidor do Hospedar), antigos em `Zomboid\Logs\logs_*` |

## Fonte da verdade

`manifest/modpack_manifest.json`:

- `version` e `game_build`.
- `mods[]`, em ordem de carregamento: `id`, `workshop_id`, `title`.
- `removed[]` (`id`, `workshop_id`, `reason`).
- `workshop_items[]`.

O `Mods=`/`WorkshopItems=` de `host_templates/modpack_coop.ini`, o `MOD_LIST.md` e o `mods\default.txt` que o launcher escreve **têm que bater com o manifesto**. Ao mudar um mod: manifesto → template → MOD_LIST → coleção da Steam (`steam_collection_id`, conta HeyLoki) → CHANGELOG → subir `version`.

**Mods locais** (fora da Workshop) têm `"local": "local_mods/<id>"` e `workshop_id` vazio no manifesto. As opções 3/4 os copiam para `Zomboid\mods\<id>`, e o checksum exige que sejam idênticos nos dois PCs. Hoje só existe o `ModpackCoopFix` (v1.1.1), que faz `Core.getKey(nil)` devolver `nil` por causa do bug do Fancy Handwork no 42.23. Não altere arquivos da Workshop; quando precisar de uma correção, faça um mod local assim.

`host_templates/` serve **só para mundo novo**. O launcher não sobrescreve a config de um mundo que já existe, porque o `ResetID` do mundo atual é diferente do modelo. Exceção (v1.1.1): a opção 4 atualiza as linhas `Mods=` e `WorkshopItems=` do `.ini` do mundo para as do modelo.

## Launcher

`ModpackCoop.bat` (com `chcp 65001`) chama `scripts\ModpackCoop.ps1` (`-Action N` roda uma função direto).

- **PowerShell 5.1**: o `.ps1` precisa de **BOM UTF-8**, senão os acentos quebram e o parse falha.
- Checar sintaxe:
  `powershell -NoProfile -Command "$e=$null; [void][System.Management.Automation.Language.Parser]::ParseFile('<caminho>',[ref]$null,[ref]$e); $e.Count"`
- Para testar funções sem o menu:
  1. Leia o `.ps1` até `# ---------- Menu ----------`.
  2. Fixe `$Root`.
  3. Rode com `Invoke-Expression`.
  4. Troque `$Zomboid`/`$BackupDir` por uma pasta falsa. Para respostas automáticas, defina uma função `Read-Host`; uma função tem precedência sobre o cmdlet.
- Trava de host: `Saves\Multiplayer\<server_name>\modpack_host.json` (`holder`, `generation`, `note`).
- Teclas do Gunworks: `$KeyFixes` / `Set-ModKeybinds`. Só troca se a tecla ainda estiver no padrão do mod e só faz backup quando altera algo.

## Versionamento (git)

- Repositório **público** desde a v1.1.2 (antes era privado): `https://github.com/HeyLokii/zomboid-modpack-coop`, branch `main`, tags `vX.Y.Z` (SemVer).
- A versão vive em `manifest/modpack_manifest.json` (`version`); o launcher mostra esse número.
- Regra de número:
  - **MAIOR**: exige mundo novo (troca de build do jogo, mod de mapa, mod que quebra save).
  - **MENOR**: mod entrou/saiu ou regra do servidor mudou (os dois PCs precisam atualizar).
  - **CORREÇÃO**: docs, launcher, presets ou teclas.
- Para lançar:
  1. Escreva `## X.Y.Z — DD/MM/AAAA` no `CHANGELOG.md` (o quê, por quê, como desfazer).
  2. `powershell -ExecutionPolicy Bypass -File scripts\Nova-Versao.ps1 -Versao X.Y.Z -Enviar`
  3. O script confere manifesto × modelo do servidor × lista do cliente, `DoLuaChecksum=true`, senhas vazias, BOM e sintaxe dos `.ps1`; sobe a versão no manifesto, commita, cria a tag e envia. `-SoConferir` só confere.
- **Nunca versionar:** `_backups/`, zips de mundo, saves, `*.db`, logs, `diagnostico_*.txt`, arquivos de mods/jar/dll, senhas. O `.gitignore` cobre isso; confira `git status` antes de commitar.
- **Atualização automática** (opção A do launcher, `Invoke-SelfUpdate`): lê `releases/latest` da API do GitHub sem login e baixa o asset `ModpackCoop-v<versão>.zip`. Por isso **toda Release precisa ter esse zip** (`git archive --format=zip --prefix=ModpackCoop/`). O launcher confere a versão dentro do zip, faz backup da pasta em `_backups` e copia por cima. Como o repositório é público, nunca commite nada pessoal e audite o zip antes de publicar.
- Evite mudar o `ModpackCoop.bat`: o cmd lê o `.bat` por posição enquanto ele roda, e a opção A sobrescreve o arquivo durante a execução.
- `.gitattributes` tem `* -text`: o git não converte finais de linha. Os arquivos ficam byte a byte como foram testados (BOM dos `.ps1` incluído).

## Rodar e testar o jogo nesta máquina (VM)

- `steam://rungameid/108600` **não** abre o jogo aqui. Use `ProjectZomboid64.exe` com o diretório de trabalho na pasta do jogo.
- Tempos: ~4 min até o menu; HOSPEDAR → COMEÇAR leva mais ~7 min.
  - Etapas: checksum → “A carregar mundo” → “A Obter Informação do Servidor” → “A entrar no jogo” (Reloading Lua) → tela preta do Viewpoint (shaders) → mundo.
- Fechar com segurança: `(Get-Process -Id <pid>).CloseMainWindow()`. Depois confira `Saving finish` em `coop-console.txt`.
- FPS: o log grava `f:<quadro> st:<ms>` em cada linha. FPS = Δquadros / Δtempo entre linhas distantes, mas só enquanto há atividade (andando, trocando câmera). Parado, sobram poucas linhas.
- Medições e hardware: `PERFORMANCE_REPORT.md`. O gargalo aqui é a CPU (Xeon 2,3 GHz), não a GPU (T4 a ~35%).

## Pendências conhecidas

- Teste com 2 jogadores ao mesmo tempo: combate, armas de fogo/ADS, veículos, safehouse/respawn, desempenho. Roteiro no `README.md`.
- Hospedar no PC do Lucas depois de importar o mundo: ainda não testado. O ponto a conferir é o personagem do ex-host.
- O preset Qualidade não foi medido. Shenandoah vs G1 sem comparação A/B.
- Erros de mods conhecidos e inofensivos: `KNOWN_ISSUES.md`.
