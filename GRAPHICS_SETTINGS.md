# Configurações gráficas

O modpack usa o **Viewpoint** (renderização 3D/primeira pessoa). Quase todo o custo gráfico está nele, não nas opções do jogo. Por isso os presets do modpack mexem no arquivo do Viewpoint:

`%USERPROFILE%\Zomboid\viewpoint-live.properties`

## Os 3 presets

| Preset do modpack | Preset gráfico do Viewpoint | Preset do shader | Para quem |
|---|---|---|---|
| **desempenho** | Potato (no menu: *Low*) | Potato | Notebook fraco / quem hospeda num PC no limite. Modo gráfico *Vanilla* do Viewpoint, sem reflexos, LOD curto, grama 1.0 |
| **equilibrado** (padrão) | Low (no menu: *Medium*) | Low | **Recomendado.** É o que foi testado como padrão |
| **qualidade** | Default (no menu: *High*) | High | PC com GPU dedicada boa |

> Os nomes internos do Viewpoint estão “um degrau abaixo” dos nomes que aparecem no menu dele: interno *Potato* = menu *Low*, interno *Low* = menu *Medium*, interno *Default* = menu *High*. Os arquivos em `graphics_presets/` usam os nomes internos.

Cada arquivo em `graphics_presets/*.properties` tem a coluna inteira daquele preset (LOD, andares, grama, chuva, corpos, distância, memória, shader). Os valores foram extraídos do próprio Viewpoint 0.1.7.2 (`scripts/gerar_presets_dev.py`), então o Viewpoint reconhece o preset como dele e **não** como “Custom”. Verificado: depois de aplicar *desempenho* e abrir o jogo, o Viewpoint manteve `graphics.preset=Potato` e `graphics.mode=Vanilla`.

Única chave extra: `grass.density` (desempenho 1.0; os outros 1.5, o valor medido no teste).

## Como aplicar

**Pelo launcher:** `ModpackCoop.bat` → *5) Escolher preset gráfico*.

**Pelo PowerShell**, com o jogo fechado:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\Apply-GraphicsPreset.ps1 -Preset equilibrado
```

O script se recusa a rodar com o jogo aberto, faz backup (`viewpoint-live.properties.bak-AAAAMMDD_HHMMSS`) e só troca as chaves do preset. O resto (teclas, posição de câmera etc.) fica como está.

**Dentro do jogo:** tecla **Delete** abre o menu do Viewpoint → *Graphics* → escolha o preset. Mexer em qualquer item individual transforma o preset em *Custom*. Isso não é problema, só deixa de bater com os arquivos do modpack.

### Como reverter

- Pegue o `.bak-*` mais recente ao lado do `viewpoint-live.properties` e renomeie-o para `viewpoint-live.properties` (com o jogo fechado).
- Ou aplique *equilibrado* de novo.
- O original da máquina do host antes dos testes está em `Zomboid\backups\viewpoint-live.properties.before_preset_test`.

## Opções do jogo (Opções → Exibição)

Nada disso foi alterado pelo modpack. É o que está no PC do host e o que se recomenda:

| Opção (`options.ini`) | Valor | Comentário |
|---|---|---|
| `frameRate` | 60 | Limite de FPS. Deixe 60 (o monitor do host é 59 Hz). |
| `vsync` | false | Ligar só se houver “rasgos” na imagem; custa FPS. |
| `lightFPS` | 15 | Frequência de atualização da luz. 15 é leve; não aumente em PC fraco. |
| `fogQuality` | 0 | Neblina na qualidade mais baixa. |
| `puddles` / `perfPuddles` | 0 | Poças desligadas: ganho de FPS na chuva. |
| `maxTextureSize` / `maxVehicleTextureSize` | 1 / 2 | Texturas médias. Notebook com pouca VRAM: ponha 1/1. |
| `bloodDecals` | 10 | Pode baixar para 5 em PC fraco. |
| `corpseShadows` | true | Desligar ajuda em área com muitos corpos. |
| `showSurvivalGuide` | **false** | O guia de sobrevivência aparecia em todo login. Foi desligado. |

## Memória (RAM) e coletor de lixo

| Onde | Valor no host | Comentário |
|---|---|---|
| Jogo, `-Xmx` no `ProjectZomboid64.json` | 3072 MB | Já é o padrão do jogo. O Viewpoint ajustou o arquivo (backup `.viewpoint-backup`). |
| Coletor | Shenandoah (`-XX:+UseShenandoahGC`) | Colocado pelo Viewpoint. Pausas curtas e menos “engasgos”. Mantido. |
| Servidor ao hospedar (`Lua\host.ini`, `memory`) | 4096 MB | Menu Hospedar → *Memória do servidor*. Em PC com menos de 16 GB, use 3 GB (o launcher faz isso sozinho). |

Hospedar = jogo + servidor no mesmo PC. No teste, o jogo usou ~6,2 GB e o servidor ~4,9 GB de RAM. **Quem tiver menos de 16 GB de RAM deve deixar o outro hospedar.**

Os números de FPS medidos estão em `PERFORMANCE_REPORT.md`.
