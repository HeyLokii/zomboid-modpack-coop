# Problemas conhecidos

Tudo abaixo aparece nos logs ou no jogo com o modpack 1.0.0 no PZ 42.23.0.

- **Impede jogar?** “Não” quer dizer que, nos testes, o jogo carregou, conectou, salvou e reconectou normalmente com o problema presente.
- **Logs:** `Zomboid\console.txt` (cliente) e `Zomboid\coop-console.txt` (servidor quando você hospeda). Cópias antigas ficam em `Zomboid\Logs\`.

## Erros de mod (benignos nos testes)

| Sintoma no log | Mod | Impede jogar? | O que fazer |
|---|---|---|---|
| `DGVQ_Core.lua:28` (pilha `KahluaThread.tableget`), 3× no carregamento | Viewpoint Hands: Loot & Inventory (DGV) | Não | Erro de inicialização do mod ao registrar ouvintes antes do Viewpoint estar pronto. As mãos/loot em 3D funcionaram. Se a animação de pegar item falhar, desative só este mod (dos dois lados). |
| `Viewpoint_Build.lua:241` em `start` | Viewpoint | Não | Ocorre no início; construção funciona. |
| `[ViewpointThrow][warn] 3D effects unavailable (NoSuchFieldException: torchCount)` | Viewpoint Advanced Throwables | Não | Só os efeitos 3D de luz do arremesso ficam desligados; arremessar funciona. Mod Java aguardando atualização para 42.23. |
| `require("NeatLockpicking/UI/NeatLockpickPanel") failed` e muitas linhas de tradução `NeatLockpicking … overwrite` | Neat Lockpicking | Não | Traduções duplicadas. Se a interface de arrombar fechadura não abrir, isso é o primeiro suspeito. |
| `NoSuchFileException … \mods\<mod>\common\media\AnimSets` (procura a pasta num caminho errado, dentro da pasta do jogo) | ZombieBuddy, VOE (3783094058) e outros | Não | O jogo procura `AnimSets` de mods que não têm essa pasta. Só log. |
| `no such function "MarzVanillaGuns_OnCreate.AttachParts"` | Marz Vanilla Guns | Não | A função que pré-instala acessórios em algumas armas não existe nesta versão do mod, então essas armas aparecem sem acessório pré-montado. |
| `no such function "Hardwood_OnCreateMaglight"` | Hardwood | Não | Função chamada ao gerar uma lanterna do mod não existe. A lanterna aparece, só sem esse ajuste inicial. |
| `Property Name not found: TunaRackPiece` (servidor) | mod de móveis/racks (tile com propriedade desconhecida) | Não | Propriedade de tile que o 42.23 não conhece; o tile carrega sem ela. |
| `FHhandleKeybinds` / `keybindID is null` em `aFancyHandwork.lua:126`, a cada tecla ou clique (milhares de vezes) | Fancy Handwork | Não | Bug do mod no 42.23 (pede a tecla da linha de título). Corrigido na v1.1.1 pelo mod local `ModpackCoopFix`. Na sessão de 18/12, com 2 jogadores, o log do host teve **zero** erros do Fancy; falta conferir o log do Lucas. Se voltar, confira se a opção 2 mostra o `ModpackCoopFix` instalado nos dois PCs. |
| `Object tried to call nil in weaponClass` em `PRD_CorpsePose.lua:111` (pilha passa por `onHit` e às vezes `BrutalAttack.lua`), a cada golpe corpo a corpo (534 em ~2h30) | Proper Ragdolls + Brutal Handwork | Não | O Brutal recria o `getCategories()` das armas devolvendo um Set (sem `get`); o Proper Ragdolls chama `get(i)`. Efeito: só a pose do corpo daquele golpe volta ao padrão do jogo. Corrigido na v1.1.3 pelo `ModpackCoopFix` (ainda **não validado em jogo**). |
| `broken modid "N&CsNarcotics" … remove "&"` | N&C’s Narcotics | Não | O autor usou `&` no ID. O jogo avisa mas carrega; o checksum passou. Não renomear (quebraria a lista dos dois lados). |

## Mapa / motor

| Sintoma | Impede? | Explicação |
|---|---|---|
| `invalid room metaID … in cell 25,33 while reading map_meta.bin` (×4, servidor) | Não | Aparece desde 14/12 em **todos** os mundos, incluindo o `teste_mp`. Um mod de mapa define cômodos que o jogo não reconhece numa célula. Não corrompe o save. |
| `Basements.mergeRoomsOntoMetaCell > duplicate RoomDef.metaID` | Não | Porões (vanilla 42) sobre cômodos de mods de mapa. |
| `wrong player connection index (-1)` e `EquipPacket` inconsistente, 1× ao conectar | Não | Pacote de equipamento chega antes do jogador estar registrado. Some depois do login. |
| Avisos de transição de animais | Não | Vanilla 42.x. |

## Ambiente / uso

| Problema | Solução |
|---|---|
| O guia de sobrevivência abre em todo login | Desligado (`showSurvivalGuide=false` no `options.ini`). Se voltar: Opções → desmarcar o guia, ou feche com *Fechar*. |
| `steam://rungameid/108600` não abriu o jogo nesta VM | Abrir pela Steam normalmente ou direto pelo `ProjectZomboid64.exe` da pasta do jogo. O ZombieBuddy carrega dos dois jeitos. |
| Marca d’água “Ativar o Windows” na VM do host | Só visual; não afeta o jogo. |
| Na 1ª abertura com os mods Java o ZombieBuddy mostra janelas pedindo permissão (uma por mod Java, ~10) | Responder **Sim** e **lembrar**. Se negar sem querer: apague a entrada do mod em `%USERPROFILE%\.zombie_buddy\mod_approvals.json` e abra o jogo de novo. |
| Carregamento longo: ~4 min até o menu e ~7 min para entrar hospedando (com o servidor) | Normal com 117 mods + Viewpoint nesta VM. Não feche achando que travou: o log `console.txt` continua crescendo. |
| “Checksum diferente” / expulso ao entrar | Os dois precisam da **mesma versão** de todos os mods. Os dois: fechem o jogo, abram a Steam e deixem terminar os downloads, rodem o launcher → *Verificar*. **Não** desligue `DoLuaChecksum`: ele é o que impede mundos corrompidos por arquivos diferentes. |

## Não testado (precisa de 2 pessoas)

A automação desta noite não conseguiu testar com segurança: combate corpo a corpo e com armas de fogo (inclusive mirar com o ADS do Viewpoint, tecla V), dirigir veículos, os dois jogadores ao mesmo tempo (sincronia, ver o outro no mapa, safehouse, respawn) e desempenho com 2 jogadores conectados.

Ver o roteiro em `README.md` → *Primeiro teste com o Lucas*.
