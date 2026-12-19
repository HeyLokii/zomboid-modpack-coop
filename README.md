# ModpackCoop — Project Zomboid B42 para 2 jogadores

Modpack de **117 mods** (104 itens da Workshop) para o **Project Zomboid 42.23.0**, feito para o HeyLoki e o Lucas jogarem juntos num mundo hospedado por um dos dois (opção *Hospedar* do jogo, sem servidor dedicado).

**Coleção da Steam Workshop (104 itens):** https://steamcommunity.com/sharedfiles/filedetails/?id=3858263270

Prioridades, nesta ordem: **estabilidade → desempenho → jogabilidade → quantidade de mods**.

> **Situação (18/12/2026):** o mundo abre, o checksum de mods passa com `DoLuaChecksum=true`, a criação de personagem e o salvamento funcionam, e reconectar devolve o mesmo personagem. **Ainda não foi testado com 2 jogadores ao mesmo tempo**, nem combate, armas de fogo ou veículos. Faça o roteiro “Primeiro teste com o Lucas” (abaixo) antes de levar o mundo a sério.

## O que tem nesta pasta

| Arquivo / pasta | Para quê |
|---|---|
| `ModpackCoop.bat` | **Launcher.** Dê dois cliques. Menu com as 9 funções abaixo |
| `LEIA-ME_LUCAS.txt` | Instalação resumida, para quem vai só entrar no mundo |
| `README.md` | Este guia |
| `MOD_LIST.md` | Os 117 mods, em ordem de carregamento, com links e o que foi removido e por quê |
| `MOD_CONFIGURATION.md` | **Teclas** e opções importantes dos mods, e conflitos de tecla |
| `SERVER_SETTINGS.md` | Regras do servidor e do mundo (XP, pontos, PvP, safehouse, backups) |
| `GRAPHICS_SETTINGS.md` | Os 3 presets gráficos e opções de vídeo |
| `PERFORMANCE_REPORT.md` | FPS, CPU, RAM e GPU medidos, e recomendações para notebook |
| `KNOWN_ISSUES.md` | Erros conhecidos (inofensivos ou não) e soluções |
| `CHANGELOG.md` | Histórico de mudanças, com o porquê e como desfazer |
| `CLAUDE.md` | Notas técnicas para manutenção |
| `manifest/modpack_manifest.json` | Fonte da verdade: versão, lista e ordem dos mods, itens da Workshop |
| `host_templates/` | Configuração do servidor para um **mundo novo** |
| `graphics_presets/` | Os 3 presets do Viewpoint |
| `scripts/` | O launcher (`ModpackCoop.ps1`), o aplicador de preset e `Nova-Versao.ps1` (lançar versão nova no git) |
| `_backups/` | Backups automáticos feitos pelo launcher (configs e mundos) |

Tudo usa só o que já vem no Windows (PowerShell + .bat). Os mods vêm **só da Steam Workshop**. Nada é baixado de outro lugar.

## Requisitos

- Windows 10/11, Steam e Project Zomboid instalado. O jogo precisa estar **na mesma versão nos dois PCs** (42.23.0 aparece no canto do menu principal). Se a Steam atualizar o jogo de um e não do outro, o checksum falha.
- ~3 GB livres para os mods.
- **16 GB de RAM para hospedar** (o jogo + o servidor usam ~11 GB). Para só entrar no mundo do outro, 8 GB funcionam, mas no limite.

## Instalação (fazer uma vez em cada PC)

1. Extraia o `ModpackCoop-v1.0.0.zip` (ou copie a pasta `ModpackCoop` inteira) para qualquer lugar, por exemplo `Documentos`.
2. Abra a **coleção** na Steam e clique em **Inscrever-se em todos**: https://steamcommunity.com/sharedfiles/filedetails/?id=3858263270
   - Ou: dê dois cliques em **`ModpackCoop.bat`** e escolha **1) Instalar / Atualizar mods**. Ele acha a Steam e o jogo sozinho e abre a coleção.
   - A coleção tem exatamente os 104 itens do manifesto. Não assine mods fora dela: mod a mais no PC não atrapalha, mas mod a mais **ativo** quebra o checksum.
3. Espere a Steam baixar tudo (*Biblioteca → Downloads*). Pode demorar: são ~3 GB.
4. Rode **1** de novo. Agora ele instala o **ZombieBuddy**, que carrega os mods com código Java: copia 2 arquivos do próprio item da Workshop para a pasta do jogo, com backup.
5. **Abra o jogo uma vez até o menu principal.** O ZombieBuddy vai abrir ~10 janelas, uma por mod Java, pedindo permissão. Responda **Sim** e marque para lembrar. Depois feche o jogo.
   - O primeiro início demora: ~4 min até o menu.
6. No launcher: **3) Configurar como Jogador**. Ele ativa os 117 mods na ordem certa e corrige 2 teclas do Gunworks que brigavam com o chat e com a 1ª pessoa.
7. **5) Escolher preset gráfico**: *Equilibrado* (padrão) ou *Desempenho* (notebook com vídeo integrado).
8. **2) Verificar**. Tem que terminar em “Tudo certo”.

O PC do HeyLoki já está configurado. Os passos acima são para o **Lucas**.

## Como jogar juntos

**Só um hospeda por vez.** Hoje o mundo está no PC do **HeyLoki**.

### Quem hospeda (HeyLoki)

1. Launcher → **4) Configurar como Host**. Só precisa uma vez, ou depois de receber o mundo do outro.
2. Abra o Project Zomboid → **HOSPEDAR** → servidor **`modpack_coop2`** → **COMEÇAR**. (v1.1.0: mundo novo; o antigo `modpack_coop` continua salvo.)
3. Espere. Hospedando, leva **~7 min** do clique até o personagem aparecer: checksum → carregar mundo → informação do servidor → entrar no jogo → tela preta do Viewpoint. Não feche achando que travou.
4. Com o personagem no mundo, chame o Lucas: **Shift+Tab → Amigos → Lucas → Convidar para o jogo**.

### Quem entra (Lucas)

- **Pelo convite da Steam:** aceite o convite. É o jeito mais fácil e não precisa abrir porta no roteador.
- Ou no jogo: **Entrar → Multijogador**, IP do host, porta **16261**, sem senha. Pelo IP só funciona se a porta 16261/16262 UDP do host estiver liberada. O host é uma VM na nuvem, então prefira o convite da Steam.

### Personagem

- Primeira entrada: cria o personagem, com **+30 pontos de traço** a mais, e escolhe a cidade inicial (11 opções).
- Depois disso o personagem fica salvo no mundo. Ao reconectar, volta o mesmo.
- O mundo salva sozinho a cada 15 min e ao sair. Para sair com segurança: **Esc → Sair**, e espere voltar ao menu antes de fechar o jogo.
- **O host sai por último.** Quando o host fecha, o mundo para para os dois.

## Passar o Host para o outro (o mundo muda de PC)

Use quando o Lucas for hospedar o mesmo mundo. **Nunca** hospedem o mesmo mundo nos dois PCs em dias diferentes sem passar o backup: seriam duas versões do mundo que não se juntam depois.

1. **Quem tem o mundo** fecha o jogo → launcher → **7) Exportar backup** → responde **S** (passar o host).
   - Gera `_backups\mundo_modpack_coop2_gN_<PC>_<data>.zip` (hoje ~3 MB; cresce com o tempo de jogo).
   - Marca o mundo deste PC como *entregue*. Se tentar hospedar aqui sem receber de volta, o launcher avisa e pede para digitar **ASSUMIR**.
2. Envie o `.zip` para o outro (Discord, Google Drive etc.).
3. **Quem recebe** fecha o jogo → launcher → **8) Importar backup** → arrasta o `.zip` para a janela → digita **SIM**.
   - Se já houver um mundo `modpack_coop2` nesse PC, ele é guardado antes em `_backups\antes_de_importar_<data>.zip`. Nada é apagado sem backup.
4. Quem recebeu: **4) Configurar como Host** e hospeda normalmente.

> O launcher mantém a configuração de servidor do mundo recebido; não a troca pela do modelo. Isso preserva o `ResetID`, que mantém os personagens.
>
> A exportação e a importação foram testadas, mas **hospedar no outro PC depois de importar ainda não foi testado**. A dúvida é se o personagem de quem *era* host aparece certo quando ele entra como convidado. Faça um teste curto na primeira troca e guarde o `.zip`.

## Primeiro teste com o Lucas (fazer antes de jogar pra valer)

A automação não conseguiu testar o que precisa de 2 pessoas. Na primeira sessão, confiram:

- [ ] Lucas entra pelo convite da Steam **sem erro de checksum** (se der: os dois rodam *2) Verificar*).
- [ ] Os dois criam personagem e se veem no mundo e no **mapa** (M).
- [ ] 1ª pessoa (**O**), 3ª pessoa (**Shift+O**), voltar à isométrica (**O** de novo).
- [ ] Andar, correr, entrar em casa, abrir porta, saquear, inventário (**Tab**), trocar item entre os dois.
- [ ] Combate corpo a corpo num zumbi.
- [ ] Arma de fogo: equipar, **V** para mirar (ADS), atirar, **R** recarregar, **F7** modo de disparo (Gunworks).
- [ ] Veículo: entrar, ligar, dirigir um pouco com o outro de carona.
- [ ] Reivindicar uma **safehouse** e morrer/respawnar dentro dela (se quiserem testar).
- [ ] Sair e entrar de novo (Lucas): o personagem volta igual.
- [ ] FPS dos dois (tecla **K** mostra na tela).

Se algo falhar, rode **6) Diagnosticar** no PC de quem teve o problema e guarde o `.txt` junto com `%USERPROFILE%\Zomboid\console.txt` (e, no host, `coop-console.txt`).

## Funções do launcher

| # | Função | O que faz | Precisa do jogo fechado |
|---|---|---|---|
| A | Atualizar o ModpackCoop | Baixa a versão mais nova da página Releases do GitHub, faz backup da pasta atual em `_backups` e extrai por cima. Depois feche, abra de novo e rode 3 (ou 4) e 2 | não |
| 1 | Instalar / Atualizar | Abre na Steam a coleção (se faltar item); instala o ZombieBuddy | não |
| 2 | Verificar | Steam, jogo, 104 itens, mods pelo ID (e o mod local `ModpackCoopFix`), lista de mods ativa, ZombieBuddy, memória | não |
| 3 | Configurar como Jogador | Escreve `mods\default.txt` com os 117 mods em ordem; corrige teclas do Gunworks | sim |
| 4 | Configurar como Host | O mesmo do 3, mais a configuração do servidor (mundo novo) e a memória do servidor (6 GB se o PC tem ≥ 20 GB, 4 GB se ≥ 16 GB, senão 3 GB). Só copia o modelo se o mundo ainda não existe; num mundo já criado, a configuração dele é mantida; marca o mundo como hospedado aqui | sim |
| 5 | Preset gráfico | Desempenho / Equilibrado / Qualidade | sim |
| 6 | Diagnosticar | Gera `diagnostico_<PC>_<data>.txt` com hardware, verificação e erros do log | não |
| 7 | Exportar backup | `.zip` do mundo; opcionalmente passa o host | sim |
| 8 | Importar backup | Recebe o `.zip` (guarda o mundo local antes) | sim |
| 9 | Restaurar configs | Volta qualquer backup de configuração feito pelo launcher (não mexe em mundos) | sim |

Também dá para rodar direto: `ModpackCoop.bat 2` (Verificar), `ModpackCoop.bat 6` (Diagnosticar) etc.

Toda alteração do launcher faz backup antes, em `_backups\configs_<data>_<tipo>\`.

## Atualizações

- **Mods:** a Steam atualiza sozinha ao abrir o jogo. Se um mod atualizar só num PC, o checksum falha. Os dois devem abrir a Steam, esperar os downloads terminarem e só então abrir o jogo.
- **Jogo:** idem. Os dois precisam da mesma versão.
- **Modpack:** o projeto fica no GitHub, num repositório **público** (desde a v1.1.2): https://github.com/HeyLokii/zomboid-modpack-coop. Cada versão tem uma tag (`v1.0.0`, `v1.1.0`…) e uma seção no `CHANGELOG.md`.
  - **Jeito fácil (desde a v1.1.2):** `ModpackCoop.bat` → **A) Atualizar o ModpackCoop**. Ele baixa a versão nova sozinho, guarda a antiga em `_backups` e não mexe em mundos nem na pasta do jogo.
  - Com git: `git pull` dentro da pasta `ModpackCoop` (a opção A recusa rodar num clone do git).
  - Manual: baixe o `ModpackCoop-vX.Y.Z.zip` da página **Releases** e extraia por cima da pasta. A pasta `_backups` não vem no zip; guarde a sua.
  - Se um mod entrar ou sair, atualize também a coleção da Steam (mesmos itens de `workshop_items` no manifesto).
  - Depois rode 1 → 2 → 3 (ou 4 no host). Os dois PCs precisam estar na **mesma versão** (veja `version` em `manifest/modpack_manifest.json` ou a primeira linha do *Verificar*).

## Onde ficam os backups

| Onde | O quê |
|---|---|
| `ModpackCoop\_backups\` | Feitos pelo launcher: configs alteradas e `.zip` de mundos |
| `%USERPROFILE%\Zomboid\backups\startup\` | Feitos pelo **jogo** a cada início do servidor (guarda os 10 últimos) |
| `%USERPROFILE%\Zomboid\backups\claude_*` | Configs originais do PC do HeyLoki antes da montagem do modpack |
| `%USERPROFILE%\Zomboid\Saves\Multiplayer\teste_mp` | O mundo de teste antigo, mantido como referência; não é usado pelo modpack |

## Regras que não devem ser quebradas

- **Não desligue `DoLuaChecksum`.** Ele garante que os dois têm exatamente os mesmos mods; sem ele o mundo pode corromper.
- **Não ative mods por fora** (pelo menu *Mods* do jogo) sem atualizar o manifesto: muda a ordem e quebra o checksum do outro.
- **Não edite arquivos dos mods da Workshop** para “forçar” versão: a Steam desfaz e o checksum quebra.
- **Não hospede o mundo nos dois PCs** sem passar o backup (7 → 8).
