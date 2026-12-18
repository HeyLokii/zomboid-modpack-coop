# Relatório de desempenho — ModpackCoop v1.0.0

Medições feitas em 18/12/2026, no PC do host (HeyLoki), hospedando o mundo `modpack_coop` com **1 jogador conectado** (o próprio host). Não houve teste com 2 jogadores ao mesmo tempo.

## Hardware medido

| Item | Valor |
|---|---|
| Máquina | VM na nuvem (Google Compute Engine), Windows 10 Pro |
| CPU | Intel Xeon 2,3 GHz, 8 núcleos / 16 threads |
| RAM | 24 GB |
| GPU | NVIDIA Tesla T4, 15 GB de VRAM |
| Monitor | 1920×1080, 59 Hz |
| Jogo | Project Zomboid 42.23.0, 117 mods, Viewpoint 0.1.7.2 |
| Java | `-Xmx3072m`, coletor **Shenandoah** (colocado pelo Viewpoint) |
| Limite de FPS | `frameRate=60`, vsync desligado |

## Como o FPS foi medido

O jogo grava em `console.txt`, em cada linha de log, o número do quadro e o tempo (`f:<quadro> st:<ms>`). O FPS é a diferença de quadros dividida pelo tempo entre duas linhas. Só vale enquanto o jogo escreve no log (andando, trocando de câmera); parado, quase não há linhas. Por isso cada medida abaixo foi feita **andando** pela casa inicial em Rosewood. Os números são médias de 30 a 70 segundos e excluem o carregamento.

CPU = núcleos ocupados pelo processo (100% de um núcleo = 1,0). RAM = memória em uso do processo. GPU = `nvidia-smi`.

## Resultados

| Preset | Câmera | FPS (média) | Faixa (janelas de 4–5 s) | CPU jogo | RAM jogo | GPU | VRAM |
|---|---|---|---|---|---|---|---|
| **Equilibrado** (padrão) | 1ª pessoa (3D) | **~43** (mediana) | 38–50 | ~3 núcleos | 6,2 GB | 35% | 7,2 GB |
| Equilibrado, depois de reconectar | 1ª pessoa | ~38 | 32–42,5 | — | — | — | — |
| **Desempenho** | 1ª pessoa (3D) | **38,1** (71 s) | 39–46,5 estável | 3,1 núcleos | 6,1 GB | 31–38% | 7,2–8,0 GB |
| Desempenho | isométrica (vanilla) | **40,5** (38 s) | — | — | — | — | — |
| Qualidade | — | **não medido** | — | — | — | — | — |

Servidor (o processo separado que o jogo abre ao hospedar):

| Item | Valor |
|---|---|
| CPU | ~0,03 núcleo (praticamente ocioso com 1 jogador) |
| RAM | 4,9 GB (limite configurado: 4096 MB de heap) |
| Salvamento do mundo | 386–420 ms |

Temperatura da GPU: 77–78 °C.

## O que os números dizem

1. **O gargalo nesta VM é a CPU, não a placa de vídeo.** A GPU ficou entre 31% e 38%. Trocar Equilibrado por Desempenho quase não mudou o FPS (≈43 → ≈38–46). O Xeon de 2,3 GHz é lento por núcleo, e o jogo depende de 1–3 núcleos rápidos.
2. **O preset Desempenho ajuda quem tem GPU fraca** (notebook com vídeo integrado), não quem tem CPU fraca. Nesta VM ele não compensa: o visual piora e o FPS fica igual. Por isso o padrão continua **Equilibrado**.
3. **60 FPS não foram atingidos nesta máquina** com nenhum preset medido. Num PC com CPU de desktop moderna (≥ 4 GHz) a tendência é passar de 50, mas **isso não foi medido**. Nenhum valor é prometido.
4. Hospedar custa **~11 GB de RAM no total** (jogo 6,2 + servidor 4,9). Com 16 GB fica apertado; com menos de 16 GB, o outro jogador deve hospedar.
5. O servidor quase não usa CPU com 1 jogador. Com 2 jogadores longe um do outro (duas áreas do mapa carregadas) o uso aumenta, mas não foi medido.

## Shenandoah vs G1

O Viewpoint configura o coletor **Shenandoah** no `ProjectZomboid64.json` e ele ficou ativo em todos os testes. **Não houve comparação A/B com o G1** (o padrão do jogo). A troca exigiria editar o arquivo do jogo e repetir todas as medições. O Viewpoint recomenda o Shenandoah e não houve engasgos de coleta de memória nos logs. Ele foi mantido.

Para testar o G1 no futuro: com o jogo fechado, faça backup do `ProjectZomboid64.json`, troque `-XX:+UseShenandoahGC` por `-XX:+UseG1GC`, meça andando 1 minuto e compare. Para voltar, restaure o backup. A pasta do jogo também tem o backup do próprio Viewpoint, `ProjectZomboid64.json.viewpoint-backup`.

## Recomendações para o notebook do Lucas

| Situação do notebook | O que fazer |
|---|---|
| Vídeo integrado (Intel/AMD sem placa dedicada) | Preset **Desempenho**; nas Opções do jogo, texturas 1/1 (`maxTextureSize`/`maxVehicleTextureSize`); jogar mais na câmera isométrica |
| Placa dedicada (GTX/RTX) | **Equilibrado** |
| Menos de 16 GB de RAM | Não hospedar: entrar no mundo do HeyLoki. Feche navegador e Discord com vídeo |
| Na tomada | Sempre: na bateria o Windows derruba a CPU e o FPS cai muito |
| Plano de energia | “Alto desempenho” / “Melhor desempenho” |

Depois do primeiro jogo, rode o launcher → **6) Diagnosticar** no notebook do Lucas e guarde o `.txt`. Ele registra CPU, RAM, GPU e o FPS do log.

## Como repetir a medição

1. Entre no mundo e ande por 1 minuto (W/A/S/D), na câmera que quiser testar.
2. Feche o jogo.
3. Em `console.txt`, compare duas linhas distantes: `(quadro2 − quadro1) / ((tempo2 − tempo1)/1000)` = FPS médio.

Ou aperte **K** no jogo, que mostra o FPS na tela. Atenção: no Viewpoint, *K* também é o “ground mode”; veja `MOD_CONFIGURATION.md`.
