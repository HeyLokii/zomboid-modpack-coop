# Configuração dos mods: teclas, opções e conflitos

As opções de mod ficam **no PC de cada jogador**, não no servidor:

- Opções: `Zomboid\Lua\ModOptions.ini`
- Teclas: `Zomboid\Lua\keysB42.ini`

No jogo: **Opções → Mods** (opções) e **Opções → Teclas** (atalhos). O backup original de 18/12 está em `Zomboid\backups\claude_modpack_20261218_013612\`.

> Regras de sandbox dos mods (as que valem para o mundo) ficam no servidor: veja `SERVER_SETTINGS.md`.

## Teclas essenciais (Viewpoint + vanilla)

| Tecla | O que faz |
|---|---|
| **O** | Alterna isométrico ↔ primeira pessoa (Viewpoint) |
| **Shift+O** | Terceira pessoa |
| **;** (ou **Ç** no teclado ABNT) | Troca o ombro da câmera em 3ª pessoa |
| **Shift+;** | Câmera atrás do personagem |
| **Botão do meio (MOUSE3)** | Libera o cursor do mouse em 1ª/3ª pessoa (para clicar na interface) |
| **MOUSE4** | Olhar livre |
| **V** | Mirar (ADS) com arma de fogo, Project Viewpoint ADS. Ver conflitos abaixo |
| **PgUp** / **F9 em ADS** | Ajuste de zero da mira / calibrador do ADS |
| **Delete** | Menu do Viewpoint (gráficos, presets, câmera) |
| **TAB** | Inventário/loot em 3D |
| **F** / **R** / **G** / **E** | Pegar / pegar tudo / usar / ação rápida (com a janela de loot do Viewpoint aberta) |
| **X** | Largar item, ou cancelar arremesso preparado |
| **Q** | Menu de ações (mãos do Viewpoint); Q sozinho também grita (vanilla) |
| **K** | Modo de chão (Viewpoint); **Shift+K** modo mobília |
| **'** (apóstrofo) | Overlay do Viewpoint |
| **Alt + roda do mouse** | Campo de visão (FOV) |
| **.** | Andar automático (Viewpoint QoL) |
| **T** | Chat (no multiplayer) |
| **R** | Recarregar arma |
| **Espaço** | Ataque corpo a corpo / freio no carro |
| **Shift** | Correr; **Alt** Sprint |
| **NUM1 / NUM0** | Proximity Inventory: liga/desliga, forçar seleção |

## Conflitos de tecla encontrados

Levantados cruzando `keysB42.ini`, `ModOptions.ini` e `viewpoint-live.properties`.

### Alterados (o motivo é que as duas ações disparam ao mesmo tempo com arma na mão)

| Ação | Antes | Agora | Por quê | Reverter |
|---|---|---|---|---|
| Gunworks: alternar modo de disparo | T | **F7** | T abre o chat no MP; apertar T mudava o modo de tiro **e** abria o chat | Opções → Teclas → Gunworks → T |
| Gunworks: abrir carregador de munição | O | **F12** | O é a câmera 1ª pessoa do Viewpoint; abria a janela **e** trocava a câmera. F12 também tira screenshot da Steam (inofensivo) | Opções → Teclas → Gunworks → O |

O launcher aplica isso em *Configurar como Jogador* e *Configurar como Host* (função `Set-ModKeybinds`). Ele só troca a tecla se ela ainda estiver no padrão do mod (T/O): se você escolher outra tecla no jogo, o launcher não mexe. Num PC novo, o jogo precisa ter sido aberto uma vez antes (os arquivos de tecla só existem depois disso).

### Mantidos (dependem de contexto; observar no 1º teste)

| Tecla | Quem usa | Observação |
|---|---|---|
| **V** | ADS (mira), menu radial de veículo/animal (vanilla), Alice’s Weapon Sling (radial), Smart Radial Menu | No carro vale o radial do veículo. **Com arma na mão, ADS e o radial da bandoleira (Alice) podem abrir juntos.** Se acontecer: Opções → Teclas → *Alice’s Weapon Sling Radial Menu* → trocar para F7/F12 livre ou outra. |
| **U** | Mecânica do veículo (vanilla) e Gunworks (lançador sob o cano) | Contexto diferente (dentro/fora do veículo, arma com lançador); não atrapalha. |
| **G** | Mover (vanilla), Trava de segurança, Gunworks bipé, Arremessar (Throwables), mover item (Viewpoint) | Com arma: trava + bipé. Com granada: arremesso. Observar. |
| **Y** | Andar até (vanilla), Gunworks colocar bipé | Raro. |
| **R** | Recarregar, Keep Them Out (construir), girar (Isometric No More), pegar tudo (Viewpoint) | Cada um só age no seu modo (construção, loot aberto, arma). |
| **Espaço** | Ataque, freio, minigame de pé de cabra (Neat Lockpicking) | O minigame só existe dentro da janela dele. |
| **K** | Mostrar FPS (vanilla) e Modo de chão (Viewpoint) | Para ver FPS use o overlay ou o log. |

## Opções importantes por mod

| Mod | Opção | Valor | Comentário |
|---|---|---|---|
| ZombieBuddy | `autoFixModOrder` | ligado | Corrige a ordem dos mods Java ao carregar. Manter. |
| ZombieBuddy | `watermarkOpacity` | 0.4 | Marca d’água “ZombieBuddy vX” no canto. Pode ir a 0. |
| Project Viewpoint QoL | `enableAutoWalk`, `autoWalkZombieSafety` (raio 10) | ligado | Andar automático para sozinho se houver zumbi a 10 tiles. |
| Project Viewpoint QoL | `autoOpenDoors` | ligado | Abre portas andando em 1ª pessoa. |
| Project Viewpoint QoL | `classicCamera` | desligado | Ligar se o movimento da câmera der enjoo. |
| Viewpoint Advanced Throwables | `effectQuality` 2, `effectLights` ligado | padrão | Os efeitos de luz já não funcionam no 42.23 (ver KNOWN_ISSUES). Pode baixar a qualidade para 0–1 sem perder nada. |
| DGV Viewpoint QoL | `dots`, `gauge`, `info`, `aimList` | ligado | HUD de munição e mira em 1ª pessoa. |
| Smart Radial Menu | `requireHold` desligado, `showSRMAfterVanilla` ligado | padrão | Mostra o menu do mod depois do vanilla. |
| Neat UI Equipment | padrão | | Painel de equipamento ao lado do inventário. |
| Proximity Inventory | destaque ligado | | Junta contêineres próximos numa lista só. |

## Mods com opções no Sandbox (servidor)

Ficam em `Zomboid\Server\modpack_coop2_SandboxVars.lua` (v1.1.0) e valem para os dois. Os valores escolhidos e o porquê estão em `SERVER_SETTINGS.md`, seção *v1.1.0 → Mods* (Companion Dogs, The Only Cure, Neat Lockpicking, Take a Bath and Shower, Cye's Push Doors, cápsulas do Hot Brass, Ammo Loot Drop). Mude só com o servidor parado e, no próximo login, os dois jogadores recebem a mudança.
