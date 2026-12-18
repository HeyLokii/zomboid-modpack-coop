# Configurações do servidor — `modpack_coop`

Arquivos (no PC de quem hospeda, pasta `%USERPROFILE%\Zomboid\Server\`):

| Arquivo | O que é | Modelo no projeto |
|---|---|---|
| `modpack_coop.ini` | Regras do servidor (PvP, backups, mods, safehouse…) | `host_templates/modpack_coop.ini` |
| `modpack_coop_SandboxVars.lua` | Regras do mundo (zumbis, loot, XP, pontos de traço…) | `host_templates/modpack_coop_SandboxVars.lua` |
| `modpack_coop_spawnregions.lua` | Lista de cidades para nascer | `host_templates/modpack_coop_spawnregions.lua` |
| `modpack_coop_spawnpoints.lua` | Pontos de spawn (vazio: usa os das cidades) | `host_templates/modpack_coop_spawnpoints.lua` |

Tudo foi derivado do `teste_mp` (que continua intacto como referência). **Todas as configurações são provisórias**: ajuste à vontade e registre no `CHANGELOG.md`.

> ⚠️ Editar o `.ini`/`.lua` só com o jogo **fechado**. Mudanças no `SandboxVars.lua` em mundo já criado: a maioria vale na próxima vez que o Host for iniciado. Algumas (como população inicial) só afetam áreas ainda não visitadas.

## O que mudou em relação ao `teste_mp` (e por quê)

| Configuração | teste_mp | modpack_coop | Por quê | Como reverter |
|---|---|---|---|---|
| `PVP` | true | **false** | Pedido: coop, sem PvP | `PVP=true` |
| `PVPLogToolChat` | true | false | Sem PvP, não faz sentido | — |
| `PauseEmpty` | true | true | Mundo pausa sem ninguém conectado | `PauseEmpty=false` |
| `MaxPlayers` | 32 | **4** | Só 2 jogadores; menos memória reservada | aumentar |
| `PublicName` | teste_mp | Modpack Coop | Nome exibido | — |
| `Public` | false | false | Não aparece na lista pública | — |
| `AnnounceDeath` | false | **true** | Avisar no chat quando alguém morre | `false` |
| `SaveWorldEveryMinutes` | 0 | **15** | Salvamento automático a cada 15 min (antes só ao sair) | `0` |
| `BackupsCount` | 5 | **10** | Guardar mais backups automáticos | — |
| `BackupsPeriod` | 0 | **60** | Backup automático a cada 60 min de jogo | `0` desliga |
| `BackupsOnStart` / `BackupsOnVersionChange` | true | true | Backup ao iniciar e quando o jogo atualiza | — |
| `PlayerSafehouse` | false | **true** | Pedido: poder reivindicar casa (safehouse) | `false` |
| `SafehouseDaySurvivedToClaim` | 0 | 0 | Pode reivindicar no dia 1 | — |
| `SafehouseAllowNonResidential` | false | **true** | Permite safehouse em loja/galpão/delegacia | `false` |
| `SafehouseAllowRespawn` | false | **true** | Pedido: renascer na safehouse após morrer | `false` |
| `PlayerRespawnWithOther` | false | **true** | Pode renascer perto do outro jogador | `false` |
| `MapRemotePlayerVisibility` | 1 | **3** | Pedido: ver o outro jogador no mapa (3 = sempre) | `1` = escondido |
| `SleepAllowed` | false | **true** | Pode dormir (só passa o tempo se os dois dormirem) | `false` |
| `SleepNeeded` | false | false | Sono não é obrigatório em MP (evita um esperar o outro) | `true` |
| `DoLuaChecksum` | true | **true** | Garante que os dois têm os mesmos arquivos. **Não desligar** (ver KNOWN_ISSUES) | — |
| `Mods` / `WorkshopItems` | 155 mods | **117 mods / 104 itens** | Curadoria (ver `MOD_LIST.md`) | ver MOD_LIST |
| `ServerWelcomeMessage` | — | mensagem com as teclas principais | Ajuda no 1º login | — |

Outros valores relevantes que ficaram como estavam: `Password=` (vazio — o servidor é aberto, mas só é alcançável por quem tem o IP/convite Steam), `Open=true`, `AllowCoop=true`, `SteamVAC=true`, `UPnP=true`, portas `16261/16262`, `VoiceEnable=true`, `Faction=true`, `PlayerBumpPlayer=false`, `HidePlayersBehindYou=true`, anti-cheat no padrão.

## Sandbox (regras do mundo)

| Configuração | Valor | Observação |
|---|---|---|
| `CharacterFreePoints` | **30** | Pedido: +30 pontos de traço. Verificado no jogo: a tela de traços mostra 38 (8 da profissão + 30). |
| `MultiplierConfig.Global` (+ `GlobalToggle=true`) | **2.0** | Pedido: XP 2x em todas as perícias. |
| `ZombieConfig.PopulationMultiplier` | **0.75** (era 0.65) | Um pouco mais de zumbis que o teste, ainda abaixo do Normal (1.0). Pesa no FPS em cidade. |
| `ZombieConfig.RespawnHours` | **72** (era 0) | Zumbis voltam devagar em áreas limpas, a cada 3 dias. |
| `ZombieConfig.RespawnMultiplier` | **0.1** (era 0) | Volta só 10% por ciclo; mantém o mundo vivo sem lotar. Para desligar: `RespawnHours = 0.0`. |
| `StarterKit` | false | Sem kit inicial. |
| `Zombies` | 4 (Normal) | herdado |
| `Distribution` | 1 (Zonas urbanas) | herdado |
| `DayLength` | 4 (1h30 por dia) | herdado |
| `WaterShut` / `ElecShut` | 2 (0–30 dias) | herdado |
| Loot | ~0.6 na maioria; comida 0.8; armas de fogo 1.2; chaves 0.4 | herdado (loot um pouco escasso, armas de fogo mais comuns) |
| `ZombieLore.Speed` | 4 (Aleatório) com `SprinterPercentage = 0` | Na prática: mistura de desajeitados, sem corredores |
| `Strength` / `Toughness` | Normal / Aleatório | herdado |
| `Transmission` / `Mortality` | Sangue e saliva / 2–3 dias | herdado (padrão) |
| `Cognition` | Navegação básica | herdado |
| `Sight` / `Hearing` | Aleatório entre Normal e Fraca | herdado (padrão) |
| `CarSpawnRate` | 3 | herdado |
| `HoursForCorpseRemoval` | 216 h | Corpos somem após 9 dias; ajuda o FPS em áreas com muito combate |

Blocos de sandbox de mods **removidos** (KenshiArsenal, ScrapGoM, UmbrellaOS, UmbrellaOSBuildingEditor, VFE…) foram tirados do arquivo; os blocos dos mods que ficaram foram mantidos com os valores do teste.

## Lista de cidades para nascer

O vanilla esconde as cidades em multiplayer (filtro `only_for_game_mode = SANDBOX`). O arquivo `modpack_coop_spawnregions.lua` lista as 11 cidades com nomes próprios, por exemplo “Rosewood (KY)”, o que contorna o filtro. **Verificado no jogo**: as 11 aparecem na tela de spawn.

Cidades: Brandenburg, Echo Creek, Ekron, Fallas Lake, Irvington, March Ridge, Muldraugh, Riverside, Rosewood, Valley Station e West Point.

## Como reverter tudo

- Os arquivos originais do `teste_mp` não foram tocados. Para voltar ao teste, é só hospedar `teste_mp` de novo.
- **Atenção**: o `mods/default.txt` do cliente foi trocado para a lista do modpack. O original está em `Zomboid/backups/claude_modpack_<data>/default.txt`. Restaure-o (ou use o launcher → *Restaurar configs*) antes de hospedar o `teste_mp`, senão o checksum dele falha.
- O `Lua/host.ini` foi alterado (`servername=modpack_coop`, `memory=4096`). Backup na mesma pasta.
