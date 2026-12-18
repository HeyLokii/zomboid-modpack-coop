# Configurações do servidor — `modpack_coop2` (v1.1.0)

> **v1.1.0:** o servidor/mundo passou a se chamar **`modpack_coop2`** (campo `server_name` do manifesto). Mundo novo porque a data/hora de início e a população inicial só valem na criação do mundo. O mundo antigo `modpack_coop` **não foi apagado nem alterado**: continua em `Saves\Multiplayer\modpack_coop` e pode ser hospedado pelo nome antigo. Os modelos em `host_templates/` mantêm o nome `modpack_coop*`; o launcher os copia como `modpack_coop2*`.

Arquivos (no PC de quem hospeda, pasta `%USERPROFILE%\Zomboid\Server\`):

| Arquivo | O que é | Modelo no projeto |
|---|---|---|
| `modpack_coop2.ini` | Regras do servidor (PvP, backups, mods, safehouse…) | `host_templates/modpack_coop.ini` |
| `modpack_coop2_SandboxVars.lua` | Regras do mundo (zumbis, loot, XP, pontos de traço…) | `host_templates/modpack_coop_SandboxVars.lua` |
| `modpack_coop2_spawnregions.lua` | Lista de cidades para nascer | `host_templates/modpack_coop_spawnregions.lua` |
| `modpack_coop2_spawnpoints.lua` | Pontos de spawn (vazio: usa os das cidades) | `host_templates/modpack_coop_spawnpoints.lua` |

Tudo foi derivado do `teste_mp` (que continua intacto como referência). **Todas as configurações são provisórias**: ajuste à vontade e registre no `CHANGELOG.md`.

> ⚠️ Editar o `.ini`/`.lua` só com o jogo **fechado**. Mudanças no `SandboxVars.lua` em mundo já criado: a maioria vale na próxima vez que o Host for iniciado. Algumas (como população inicial) só afetam áreas ainda não visitadas.

## O que mudou em relação ao `teste_mp` (e por quê)

| Configuração | teste_mp | modpack_coop | Por quê | Como reverter |
|---|---|---|---|---|
| `PVP` | true | **true** (v1.0.0: false) | v1.1.0: “PvP: manter padrão do jogo”. Com `SafetySystem=true` cada jogador começa protegido e só fere outro se alguém ligar o modo PvP (caveira) | `PVP=false` |
| `PVPLogToolChat` | true | false | Só registro em arquivo (`PVPLogToolFile=true`) | — |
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
| `WaterShut` / `ElecShut` | 2 (0–30 dias), com `WaterShutModifier`/`ElecShutModifier` = **30** | v1.1.0: água e luz por 30 dias (antes 14) |
| Loot | ver tabela da v1.1.0 abaixo | v1.0.0 tinha ~0.6 na maioria |
| `ZombieLore.Speed` | 4 (Aleatório) com `SprinterPercentage = 0` | Na prática: mistura de desajeitados, sem corredores |
| `Strength` / `Toughness` | Normal / **Normal** | v1.1.0: Toughness Aleatório → Normal (“equilibrado”) |
| `Transmission` / `Mortality` | Sangue e saliva / 2–3 dias | herdado (padrão) |
| `Cognition` | Navegação básica | herdado |
| `Sight` / `Hearing` | Aleatório entre Normal e Fraca | herdado (padrão) |
| `CarSpawnRate` | **4** (Normal) | v1.1.0 (antes 3 = Baixa) |
| `HoursForCorpseRemoval` | **96 h** | v1.1.0 (antes 216 h): corpos somem em 4 dias; menos objetos = mais FPS |

Blocos de sandbox de mods **removidos** (KenshiArsenal, ScrapGoM, UmbrellaOS, UmbrellaOSBuildingEditor, VFE…) foram tirados do arquivo; os blocos dos mods que ficaram foram mantidos com os valores do teste.

## Lista de cidades para nascer

O vanilla esconde as cidades em multiplayer (filtro `only_for_game_mode = SANDBOX`). O arquivo `modpack_coop_spawnregions.lua` lista as 11 cidades com nomes próprios, por exemplo “Rosewood (KY)”, o que contorna o filtro. **Verificado no jogo**: as 11 aparecem na tela de spawn.

Cidades: Brandenburg, Echo Creek, Ekron, Fallas Lake, Irvington, March Ridge, Muldraugh, Riverside, Rosewood, Valley Station e West Point.

## Como reverter tudo

- Os arquivos originais do `teste_mp` não foram tocados. Para voltar ao teste, é só hospedar `teste_mp` de novo.
- **Atenção**: o `mods/default.txt` do cliente foi trocado para a lista do modpack. O original está em `Zomboid/backups/claude_modpack_<data>/default.txt`. Restaure-o (ou use o launcher → *Restaurar configs*) antes de hospedar o `teste_mp`, senão o checksum dele falha.
- O `Lua/host.ini` foi alterado (v1.1.0: `servername=modpack_coop2`, `memory=6144`). Backup em `_backups\configs_<data>_host`.

## v1.1.0 — tudo o que mudou (antes → agora → por quê)

Fonte de cada nome: o próprio `SandboxVars.lua`/`.ini` e o `sandbox-options.txt` de cada mod. Nenhuma opção foi inventada. Requisitos principais **mantidos**: +30 pontos, XP 2x, início às 07:00, água/luz por 30 dias, veículos em boas condições.

### Servidor (`.ini`)

| Opção | Antes | Agora | Por quê |
|---|---|---|---|
| `PVP` | false | **true** | Pedido: PvP no padrão do jogo. O `SafetySystem=true` (já estava) mantém cada um protegido até ligar o PvP manualmente |
| `Faction` | true | true | Pedido: facções ativadas (já estava). `FactionDaySurvivedToCreate=0`, `FactionPlayersRequiredForTag=1` |
| `PauseEmpty`, `SleepAllowed=true`, `SleepNeeded=false`, `MaxPlayers=4`, `DoLuaChecksum=true`, safehouse + respawn na base/perto do outro, `MapRemotePlayerVisibility=3`, backups | — | sem mudança | Já atendiam o pedido |

**Fogo amigo na facção.** O jogo não tem opção de servidor para isso; ele é controlado **na própria facção**: Facção → caixa *“Habilitar PvP corpo a corpo na facção”* (`setFactionPvp`). Desmarcada (padrão), o jogo bloqueia dano entre membros. O bloqueio fica no `CombatManager` do jogo (conferido no `projectzomboid.jar`), que é por onde passam os golpes e tiros vanilla e os dos mods de arma que usam o sistema de combate do jogo (Gunworks/GoM, Brutal Handwork). **Não foi testado em jogo** (pedido para não testar). Se aparecer dano entre vocês: confira que os dois estão na mesma facção com a caixa desmarcada e que ninguém está com o modo PvP (caveira) ligado. Plano B: `PVP=false` desliga todo dano entre jogadores.

### Tempo e início (só valem em mundo novo)

| Opção | Antes | Agora | Por quê |
|---|---|---|---|
| `StartTime` | 2 (09:00) | **1 (07:00)** | Pedido |
| `StartMonth`/`StartDay` | 7 / 9 | 7 / 9 | 9 de julho, já estava |
| `DayLength` | 4 (1h30) | 4 | já estava |
| `WaterShutModifier` / `ElecShutModifier` | 14 | **30** | Pedido: água e luz por 30 dias |

### Loot (multiplicadores)

| Opção | Antes | Agora |
|---|---|---|
| `FoodLootNew` (perecível) | 0.8 | **1.0** |
| `CannedFoodLootNew` (não perecível) | 0.6 | **0.8** |
| `WeaponLootNew` (corpo a corpo) | 0.6 | **0.8** |
| `RangedWeaponLootNew` (armas de fogo) | 1.2 | 1.2 |
| `AmmoLootNew` | 0.6 | **0.8** |
| `MedicalLootNew` | 0.6 | **0.8** |
| `SurvivalGearsLootNew` | 0.6 | **1.0** |
| `MechanicsLootNew` | 0.6 | **1.0** |
| `SkillBookLoot` | 0.6 | **1.0** |
| `RecipeResourceLoot` | 0.6 | **1.0** |
| `LiteratureLootNew` (outra literatura) | 0.6 | 0.6 |
| `ClothingLootNew` | 0.6 | **0.8** |
| `ContainerLootNew` (bolsas) | 0.6 | **0.8** |
| `KeyLootNew` | 0.4 | **0.6** |
| `MediaLootNew` / `MementoLootNew` | 0.6 | 0.6 |
| `CookwareLootNew` | 0.6 | **0.8** |
| `MaterialLootNew` / `FarmingLootNew` / `ToolLootNew` | 0.6 | **1.0** |
| `OtherLootNew` | 0.8 | 0.8 |
| `GeneratorSpawning` | 4 (Rara) | **5 (Normal)** |
| `RollsMultiplier` | 1.0 | 1.0 |
| Respawn de loot (`HoursForLootRespawn`) | 0 | 0 (desligado) |

Itens de mods: o Gunworks/GoM troca as armas vanilla (`VanillaWeaponReplacement`), então o 1.2 de armas de fogo não soma com uma segunda tabela; `MarzGuns.LootMultiplier` ficou em 1.0. A munição extra que vem de zumbis foi reduzida (ver *Mods* abaixo). Mochilas/equipamento militar do KATTAJ1 seguem os valores padrão do mod (já baixos, 0.005–0.05).

### Mundo e natureza

| Opção | Antes | Agora | Por quê |
|---|---|---|---|
| `Alarm` | 4 (Ocasional) | 4 | já estava |
| `LockedHouses` | 6 (Muito frequente) | **5 (Frequente)** | Pedido |
| `FireSpread` / `AllowExteriorGenerator` | true | true | já estava |
| `GeneratorTileRange` | 20 | **30** | Pedido |
| `GeneratorVerticalPowerRange` | 3 | 3 | já estava |
| `GeneratorFuelConsumption` | 0.1 | 0.1 | já estava |
| `FuelStationGasInfinite` | false | false | — |
| `FuelStationGasMin` / `Max` | 0.0 / 0.8 | **0.3 / 1.0** | Pedido |
| `FuelStationGasEmptyChance` | 20 | **5** | Pedido |
| `LightBulbLifespan` | 2.0 | 2.0 | já estava |
| `ErosionSpeed` | 4 (Lenta, 200 dias) | 4 | já estava |
| `MaxFogIntensity` | 1 (Normal) | **3 (Baixa)** | Pedido; também ajuda o FPS |
| `MaxRainFxIntensity` | 1 (Normal) | **3 (Baixa)** | Pedido; também ajuda o FPS |
| `FarmingSpeedNew` / `FarmingAmountNew` | 1.0 / 1.0 | **1.5 / 1.5** | Pedido (`Farming` enum ficou 3 = Normal para não somar) |
| `FishAbundance` | 2 (Fraca) | **3 (Normal)** | Pedido: peixe normal |
| `NatureAbundance`, `PlantResilience`, `PlantGrowingSeasons`, `EnableSnowOnGround`, comida/geladeira/temperatura/chuva | — | sem mudança (Normal / ligado) | já atendiam |

### Eventos

| Opção | Antes | Agora | Por quê |
|---|---|---|---|
| `Helicopter` / `MetaEvent` / `SleepingEvent` | 2 / 2 / 1 | iguais | Uma vez / Ocasional / Nunca, já estava |
| `SurvivorHouseChance`, `VehicleStoryChance`, `ZoneStoryChance` | 3 (Rara) | **4 (Ocasional)** | Pedido |
| `AnnotatedMapChance` | 4 | 4 | já estava |
| `HoursForCorpseRemoval` | 216 | **96** | Pedido |
| `BloodLevel` | 3 (Normal) | **2 (Baixo)** | Pedido |
| `BloodSplatLifespanDays` | 0 (nunca some) | **7** | Pedido |
| `FenceThumpersRequired` / `FenceDamageMultiplier` | 25 / 1.0 | iguais | já estava |
| `Map.AllowMiniMap` | false | **true** | Pedido |
| `Map.MapNeedsLight` | true | **false** | Pedido |
| `Map.AllowWorldMap` / `MapAllKnown` | true / false | iguais | já estava |

### Personagem

| Opção | Antes | Agora | Por quê |
|---|---|---|---|
| `CharacterFreePoints` / XP `Global` 2.0 | 30 / 2.0 | iguais | requisitos principais |
| `ConstructionBonusPoints` | 3 (Normal) | **4 (Alta)** | Pedido |
| `MultiHitZombies` | false | **true** | Pedido |
| `FirearmNoiseMultiplier` | 1.0 | **0.8** | Pedido |
| `FirearmJamMultiplier` | 1.0 | **0.7** | Pedido |
| `FirearmMoodleMultiplier` / `FirearmWeatherMultiplier` | 1.0 | **0.8** | Pedido |
| `LiteratureCooldown` | 45 | **15** | Pedido |
| `MinutesPerPage` | 2.0 | **1.0** | Pedido |
| `LevelForDismantleXPCutoff` | 0 | **5** | Pedido |
| `LevelForMediaXPCutoff` | 3 | **5** | Pedido |
| `EasyClimbing` | false | **true** | Pedido |
| `BoneFracture`, `InjurySeverity`, `FirearmHeadGearEffect`, `AttackBlockMovements`, `AllClothesUnlocked=false`, `NegativeTraitsPenalty=1`, `SeeNotLearntRecipe`, `StarterKit=false` | — | sem mudança | já atendiam |

### Veículos

| Opção | Antes | Agora | Por quê |
|---|---|---|---|
| `RecentlySurvivorVehicles` | 2 (Baixa) | **3 (Normal)** | Pedido |
| `ZombieAttractionMultiplier` | 1.0 | **0.7** | Pedido |
| `CarSpawnRate` | 3 (Baixa) | **4 (Normal)** | Pedido |
| `ChanceHasGas` | 2 (Normal) | **3 (Alta)** | Pedido |
| `InitialGas` | 2 (Pouca) | **3 (Normal)** | Pedido |
| `CarGasConsumption` | 1.0 | **0.8** | Pedido |
| `CarGeneralCondition` | 3 (Normal) | **4 (Alto)** | Pedido (requisito principal: veículos em boas condições) |
| `CarDamageOnImpact` | 3 (Normal) | **2 (Baixo)** | Pedido |
| `SirenShutoffHours` | 0.0 | **0.5** | Pedido |
| `LockedCar` 4, `CarAlarm` 3 (Rara), `TrafficJam`, `PlayerDamageFromCrash`, `DamageToPlayerFromHitByACar` 1 (Nenhum), `SirenEffectsZombies` | — | sem mudança | já atendiam |

### Animais

| Opção | Antes | Agora | Por quê |
|---|---|---|---|
| `AnimalStatsModifier` | 4 (Normal) | **5 (Lenta)** | Pedido: necessidades caem devagar |
| `AnimalGrassRegrowTime` | 240 | **168** | Pedido |
| `AnimalSoundAttractZombies` | true | **false** | Pedido |
| gestação, choco, idade, leite/lã (4 = Normal), `AnimalRanchChance` 5, `AnimalMetaPredator=false`, `AnimalMatingSeason=true`, pegadas/trilhas 4 | — | sem mudança | já atendiam |

### Zumbis

| Opção | Antes | Agora | Por quê |
|---|---|---|---|
| `PopulationMultiplier` | 0.75 | 0.75 | Pedido, já estava |
| `ZombieLore.Toughness` | 4 (Aleatório) | **2 (Normal)** | “Força e resistência equilibradas” |
| `ZombieConfig.PopulationPeakMultiplier` | 1.5 | **1.25** | **Desvio por desempenho**: o pico (dia 28) ficava em 0.75×1.5 ≈ 1.1× o normal; com 1.25 fica ≈ 0.94×. Menos zumbis carregados em 1ª/3ª pessoa (Viewpoint), onde o FPS cai mais |
| `ZombieConfig.RallyGroupSize` | 20 | **15** | **Desvio por desempenho**: hordas menores, menos picos de FPS |
| `PopulationStartMultiplier` | 1.0 | 1.0 | mantido |
| `RespawnHours` 72, `RespawnMultiplier` 0.1, `ZombieMigrate`, `Transmission` 1, `SprinterPercentage` 0 | — | sem mudança | Pedido, já estava |

### Mods (sandbox)

| Mod | Opção | Antes | Agora | Por quê |
|---|---|---|---|---|
| Companion Dogs | `MaxCompanions` | 0 (sem limite) | **1** | Cerca de 1 cão por jogador |
| Companion Dogs | `NeedsRateMultiplier` | 1.0 | **0.75** | Manutenção (fome/sede) mais leve |
| Companion Dogs | `LoyaltyDecayPerDay` | 12 | **8** | Lealdade cai mais devagar |
| The Only Cure | `SurgeryRiskMultiplier` | 1.0 | **0.7** | Cirurgia moderadamente mais fácil |
| The Only Cure | `ConvalescenceDays` | 5 | **3** | Recuperação mais curta |
| The Only Cure | `CicatrizationSpeed` | 1 | **2** | Cicatriza mais rápido (escala 1–10) |
| Neat Lockpicking | `BreakChanceAtZeroSkill` | 50 | **35** | Um pouco mais fácil |
| Neat Lockpicking | `RandomPinCountMax` | 7 | **6** | Fechaduras um pouco menores |
| Take a Bath and Shower | `ShowerConsumeWater` | 80 | **50** | Menos água por banho |
| Take a Bath and Shower | `WashInBathConsumeWater` | 0.8 | **0.6** | Menos água na banheira |
| Cye's Push Doors | `DamagePlayers` / `KnockDownPlayers` | true | **false** | Sem dano/queda acidental em jogador |
| Hot Brass (cápsulas) | `PermanentCasings` | true | **false** | Cápsulas somem (menos objetos no chão) |
| Ammo Loot Drop (GoM) | `DropRate` | 1.8 | **1.0** | Menos munição solta de zumbis |
| Ammo Loot Drop (GoM) | `LooseRoundsMax` | 10 | **6** | Idem |
| Ammo Loot Drop (GoM) Box | `DropRate` | 0.18 | **0.1** | Idem (caixas) |
| Ammo Loot Drop (GoM) Magazine | `DropRate` | 0.5 | **0.3** | Idem (carregadores) |
| Common Sense | — | — | sem mudança | Recursos úteis já ligados (pé de cabra, recarregar todos os carregadores, trocar curativo…) |
| Guns of Marz / Gunworks | `MarzGuns.*` | — | sem mudança | Já substitui as armas vanilla; o equilíbrio vem do loot de armas/munição acima |
| Logs de depuração | `ViewpointThrowables.DebugLogging`, `NepSlowDiscomfort.DebugMode`, `SBFPlus.DebugLogging` | false | false | Já desligados |

### Limitações da v1.1.0

- **Nada foi testado em jogo** (pedido do HeyLoki para jogar logo). Os valores foram conferidos contra os nomes e faixas reais dos arquivos, mas o comportamento (ex.: fogo amigo na facção com armas de mod) não foi visto em partida.
- Só vale para o mundo novo `modpack_coop2`. O mundo antigo usa a configuração dele.
- O nome antigo continua hospedável; para isso troque `server_name` no manifesto (ou hospede pelo nome no menu do jogo).
