# Changelog — ModpackCoop

Formato: cada mudança diz **o quê**, **por quê** e **como desfazer**.

## 1.1.3 — 19/12/2026 (correção do erro do Proper Ragdolls)

**O quê:**
- O mod local `ModpackCoopFix` (agora na versão 1.1.0) ganhou o arquivo `ModpackCoopFix_Categories.lua`.
- O Brutal Handwork recria o `getCategories()` das armas, que não existe mais no B42, mas devolve um *Set* que não tem `get(i)`. O Proper Ragdolls chama `get(i)` nele e dava `Object tried to call nil in weaponClass` a cada golpe corpo a corpo: foram 534 erros em ~2h30 de jogo no log de 18/12.
- A correção faz esse `getCategories()` devolver uma lista com `size()`, `get(i)` e `contains(nome)`, montada a partir dos nomes das categorias (ex.: `[Axe, Blunt]`).
- Nenhum arquivo da Workshop foi alterado.

**Efeito no jogo:** o corpo do zumbi volta a cair com a pose do Proper Ragdolls em golpes corpo a corpo, e o contador de erros para de subir. A checagem de "Unarmed" do Fancy Handwork também passa a funcionar.

**Mundo e mods:** a lista de mods é a mesma. O arquivo do `ModpackCoopFix` mudou, então **os dois PCs precisam atualizar** (checksum).

**Testes:** nenhum em jogo; foi revisada só a lógica. Não há interpretador Lua nesta máquina. Ao entrar, o `console.txt` deve mostrar `ModpackCoopFix: getCategories() das armas convertido em lista`, e não deve mais aparecer `weaponClass`.

**Como desfazer:** apague `local_mods\ModpackCoopFix\42\media\lua\client\ModpackCoopFix_Categories.lua` e rode 3 (ou 4) nos dois PCs, ou volte para a v1.1.2.

## 1.1.2 — 18/12/2026 (atualização automática do modpack)

**O quê:**
- Opção nova **A) Atualizar o ModpackCoop** no launcher. Ela busca a última Release do GitHub, baixa o `ModpackCoop-vX.Y.Z.zip`, confere se é mesmo do ModpackCoop e da versão anunciada, faz backup da pasta atual em `_backups\<data>_antes_atualizar_v<versão>` e extrai por cima. Ela não mexe em mundos, na pasta do Zomboid nem nos mods; depois é preciso rodar 3 (ou 4) e 2. Num clone do git, ela recusa e manda usar `git pull`.
- O repositório do GitHub passou a ser **público**: sem acesso, o PC do Lucas não conseguiria baixar. Antes, conferi todo o histórico: nenhuma senha, e-mail, SteamID, IP ou caminho pessoal; os commits usam o e-mail noreply.
- O menu aceita letra minúscula.

**Por quê:** para não precisar mandar o zip a cada versão.

**Mundo e mods:** nada muda (é a mesma lista da v1.1.1, que já inclui o `ModpackCoopFix`).

**Testes:**
- Uma cópia da v1.1.0 foi atualizada pela opção A para a v1.1.1 direto do GitHub. Funcionou: backup feito, sem pasta duplicada, arquivos do usuário mantidos.
- Na segunda execução, a opção avisou "já está na versão mais nova".

**Como desfazer:**
- Usar o zip da v1.1.1.
- Para fechar o repositório: GitHub → Settings → Danger Zone → Change visibility. Com o repositório privado, a opção A deixa de funcionar e volta a ser preciso mandar o zip.

## 1.1.1 — 18/12/2026 (correção do erro do Fancy Handwork)

**O quê:** mod novo **local** `ModpackCoopFix`, que não vem da Workshop. Ele fica na pasta `local_mods/ModpackCoopFix` e vem dentro do zip. É o 118º da lista de mods (último em `Mods=`); os itens da Workshop continuam 104 e a coleção da Steam não muda. O mundo continua o `modpack_coop2`, sem personagem nova.

**Por quê:** o Fancy Handwork (3771638611) chama `getCore():getKey(bind.value)` para cada tecla dele, inclusive para a linha de título `[FancyHandwork]`, que não tem valor. No 42.23, `getKey(nil)` dá `NullPointerException` (*keybindID is null*). Isso acontecia a cada tecla ou clique do mouse, nos dois PCs (milhares de erros no log do Lucas, `aFancyHandwork.lua:126`). Como o erro acontece logo na primeira entrada, os atalhos do Fancy (trocar item de mão) também não funcionavam. O `ModpackCoopFix` faz `getKey(nil)` devolver `nil`, sem erro, que é o que o Fancy espera. Ele faz isso envolvendo o método `getKey` da classe `Core` na hora em que o Lua carrega. **Nenhum arquivo da Workshop foi alterado.**

**Launcher:**
- As opções 3 e 4 copiam os mods locais para `Zomboid\mods\<id>`. Se já existir uma cópia diferente, ela vai antes para `_backups`.
- A opção 2 confere se o mod local está instalado e igual ao do zip.
- Com mundo já existente, a opção 4 agora atualiza **só** as linhas `Mods=` e `WorkshopItems=` do `.ini` do mundo para as do modelo; o resto (`ResetID`, regras) não muda. Isso é necessário para o mod novo entrar no servidor do mundo atual.

**Testes:**
- Feitos: `Nova-Versao -SoConferir` (tudo OK) e as funções novas do launcher numa pasta falsa (instala, faz backup da cópia antiga, mantém o `ResetID`, atualiza a lista).
- **Não feitos:** nenhum teste em jogo. A correção só vale como resolvida depois de jogarem e o contador de erro não subir ao segurar o botão direito.

**Atualizar:** os dois PCs, com o jogo fechado. O Lucas baixa o zip, extrai por cima e roda 3, depois 2. O host roda a opção 4, depois a 2.

**Como desfazer:**
- Opção A: tirar `ModpackCoopFix` do manifesto, de `host_templates/modpack_coop.ini` e de `host_templates/client_default_mods.txt`, e rodar 3/4 nos dois PCs.
- Opção B: voltar para o zip v1.1.0 e rodar 3/4 (a opção 4 devolve a lista antiga ao servidor).
- A pasta `Zomboid\mods\ModpackCoopFix` pode ficar; fora da lista, ela não carrega.

## 1.1.0 — 18/12/2026 (configuração final para jogar)

**Mundo novo: `modpack_coop2`.** A hora de início (07:00) e a população inicial só valem na criação do mundo, então o servidor mudou de nome (campo novo `server_name` no manifesto). O mundo antigo `modpack_coop` **não foi apagado nem sobrescrito**. Pela regra do projeto, mundo novo seria versão MAIOR; ficou **1.1.0** a pedido do HeyLoki. Mods: os mesmos 117 / 104 itens (nenhum adicionado ou removido); a coleção da Steam não muda.

### Servidor e mundo
- `PVP` false → **true** (padrão do jogo), com `SafetySystem` ligado. Facções ligadas. Fogo amigo na facção fica **desligado** pela caixa *PvP na facção* (padrão desmarcada); não há opção de servidor para isso. Detalhes e plano B em `SERVER_SETTINGS.md`.
- Início 9/7 às **07:00** (era 09:00); água e luz por **30 dias** (era 14).
- Loot por categoria conforme o pedido (perecível 1.0, armas de fogo 1.2, munição 0.8, livros de perícia 1.0, chaves 0.6…); geradores Normal; postos com 30–100% de gasolina e 5% vazios; alcance do gerador 30.
- Eventos: histórias/prédios aleatórios Ocasionais; corpos somem em 96 h; sangue Baixo e manchas somem em 7 dias; minimapa liberado e mapa sem precisar de luz.
- Personagem: construção Alta, multi-acerto, armas de fogo mais fáceis (ruído 0.8, emperrar 0.7, moodle/clima 0.8), leitura 1 min/página e espera de 15 dias, cortes de XP no nível 5, escalada fácil.
- Veículos: quantidade Normal, condição Alta, gasolina Alta/Normal, consumo 0.8, dano de batida Baixo, sirene desliga em 0.5 h, atração de zumbis 0.7.
- Animais: necessidades caem devagar, capim volta em 168 h, som dos animais não atrai zumbis. Peixe Normal; agricultura 1.5×.
- Zumbis: resistência Normal (era Aleatória).
- *Desvios por desempenho* (não estavam no pedido): pico de população 1.5 → 1.25 e tamanho da horda 20 → 15. Para desfazer: `ZombieConfig.PopulationPeakMultiplier = 1.5`, `RallyGroupSize = 20`.
- Tabela completa (antes → agora → por quê) em `SERVER_SETTINGS.md`, seção *v1.1.0*.

### Mods
- Companion Dogs: 1 cão por jogador, manutenção 0.75×, lealdade cai 8/dia. TOC: risco de cirurgia 0.7, convalescença 3 dias, cicatrização 2. Neat Lockpicking: quebra 35% sem perícia, até 6 pinos. Take a Bath and Shower: banho 50 L, banheira 0.6. Cye's Push Doors: não fere nem derruba jogador. Hot Brass: cápsulas não ficam para sempre. Ammo Loot Drop: menos munição de zumbis (1.8 → 1.0; caixa 0.18 → 0.1; carregador 0.5 → 0.3; até 6 balas soltas).

### Launcher
- O nome do mundo vem do manifesto (`server_name`). Os modelos continuam `host_templates/modpack_coop*` e são copiados com o nome novo.
- Memória do servidor: **6 GB** se o PC tem ≥ 20 GB de RAM (VM do host, 22–24 GB), 4 GB se ≥ 16 GB, senão 3 GB.
- Com mundo já existente, a opção 4 continua **sem** sobrescrever a config dele.
- *Desfazer:* tirar `server_name` do manifesto volta para `modpack_coop`.

### Neste PC
- Opção 4 aplicada: `Server\modpack_coop2.*` criados a partir do modelo, `Lua\host.ini` = `servername=modpack_coop2`, `memory=6144`. Backups em `_backups\configs_20261218_1926*`. A trava de host é gravada quando a opção 4 roda com o mundo já criado (rode de novo depois da 1ª sessão).
- Preset gráfico: sem mudança (o Desempenho já usa o modo mais leve do Viewpoint).

### Testes
- **Nenhum teste em jogo**, a pedido do HeyLoki. Conferido: nomes e faixas das opções contra os arquivos reais, `Nova-Versao.ps1 -SoConferir` e o launcher (opção 4 rodou).

## 1.0.0 — 18/12/2026 (primeira versão)

Montado a partir do mundo de teste `teste_mp` (Build 42.23.0, 157 mods ativos no cliente), que foi **mantido intacto** como referência.

### Mods

- **De 157 para 117 mods ativos** (104 itens da Workshop). 41 saíram: 39 da lista do servidor e 2 que estavam só na lista local do cliente. Motivos, um por um, em `MOD_LIST.md`: duplicados, frameworks de armas que se sobrepõem ao Gunworks/GoM, pacotes enormes (o Xanny Arms tinha 3 GB), itens retirados da Workshop, mods sem atualização desde antes do B42, e drop de munição/armas que deixava o jogo fácil.
  - *Por quê:* estabilidade e memória. Cada framework de armas a mais redefine os mesmos itens e aumenta o risco de checksum/erro de script.
  - *Desfazer:* nenhum mod foi desinscrito na Steam. Para voltar um, siga “Como reverter / adicionar um mod” em `MOD_LIST.md`. A lista completa do `teste_mp` está em `Zomboid\Server\teste_mp.ini`.
- **Adicionado:** `ProjectViewpointADS` (Recoil & ADS), que substitui o `XannyArmsViewpoint` e dá mira pela mira da arma (tecla V).
  - *Desfazer:* tirar de `Mods=`/`WorkshopItems=` e do manifesto.
- **Ordem de carregamento fixada** no manifesto: ZombieBuddy, Viewpoint, Redraw e Improved Hair Menu primeiro.
  - *Por quê:* fora dessa ordem o checksum entre cliente e servidor falhou nos testes.
  - *Desfazer:* não recomendado.

### Servidor (`host_templates/`, ativo em `Zomboid\Server\modpack_coop*`)

Detalhes e valores em `SERVER_SETTINGS.md`.

- Mundo novo **`modpack_coop`**, separado do `teste_mp`.
- **+30 pontos de traço**, **XP 2,0×**.
- `DoLuaChecksum=true` (nunca desligar), PvP desligado, jogadores visíveis no mapa, pausa com servidor vazio.
- Safehouse com respawn, backups automáticos (início, troca de versão e a cada 60 min; guarda 10), save a cada 15 min.
- 11 cidades para nascer, mensagem de boas-vindas com as teclas principais.
- *Desfazer:* o backup das configs originais do HeyLoki está em `Zomboid\backups\claude_modpack_20261218_013612\`. Para voltar ao mundo antigo, basta hospedar `teste_mp`.

### Cliente (PC do HeyLoki)

| Mudança | Arquivo | Por quê | Desfazer |
|---|---|---|---|
| Lista de mods = manifesto (117) | `Zomboid\mods\default.txt` | O ZombieBuddy só carrega mods Java que estão nesta lista | `backups\claude_modpack_20261218_013612\default.txt` |
| ZombieBuddy instalado (jar + dll + `-agentlib:zbNative`) | pasta do jogo, `ProjectZomboid64.json` | Mods Java (Viewpoint e outros 10) não funcionam sem ele | Remover a flag do `.json` e os 2 arquivos (o `.json` tem backup do launcher); ou *Verificar arquivos* na Steam |
| Preset gráfico **Equilibrado** | `Zomboid\viewpoint-live.properties` | Melhor relação visual/FPS medida | Launcher → 5, ou `Zomboid\backups\viewpoint-live.properties.before_preset_test` |
| Guia de sobrevivência desligado | `Zomboid\options.ini` (`showSurvivalGuide=false`) | Abria em todo login | `Zomboid\backups\options.ini.before_survivalguide_off` |
| Gunworks: modo de disparo **T → F7** | `Zomboid\Lua\ModOptions.ini`, `keysB42.ini` | T também abre o chat | Launcher → 9 (backup `_backups\configs_20261218_070228_teclas`) ou Opções → Teclas |
| Gunworks: carregador **O → F12** | idem | O é a 1ª pessoa do Viewpoint | idem |
| Memória do servidor 6144 → 4096 MB, `servername=modpack_coop` | `Zomboid\Lua\host.ini` | 4 GB bastaram com 117 mods (o servidor ocupou 4,9 GB de RAM no total) e sobra RAM para o jogo no mesmo PC; o launcher usa 3 GB em PCs com menos de 16 GB | Menu Hospedar → Memória do servidor; original em `backups\claude_modpack_20261218_013612\host.ini` |

### Launcher (`ModpackCoop.bat` + `scripts\ModpackCoop.ps1`)

- 9 funções: instalar/atualizar, verificar, configurar jogador, configurar host, preset gráfico, diagnosticar, exportar e importar mundo, restaurar configs. Detalhes em `README.md`.
- Toda alteração faz backup antes em `_backups\`. O backup nunca sobrescreve outro do mesmo segundo.
- **Trava de host** (`modpack_host.json` dentro da pasta do mundo): evita que os dois hospedem versões diferentes do mesmo mundo.
- *Configurar como Host* **não** troca a configuração de servidor de um mundo que já existe.
  - *Por quê:* o `ResetID` do modelo é diferente do mundo atual. Trocar faria o jogo pedir personagem nova.
- *Testado:*
  - Verificar, Instalar ZombieBuddy (pasta falsa), teclas do Gunworks (PC real), Exportar (mundo real) e Importar + Configurar Host (pasta falsa).
- *Não testado:* hospedar no 2º PC depois de importar.

### Versionamento

- Projeto no GitHub (privado), tag `v1.0.0`. `.gitignore` exclui backups, saves, logs, diagnósticos e arquivos de mods; `.gitattributes` mantém os arquivos byte a byte.
- `scripts/Nova-Versao.ps1`: confere a consistência do modpack e cria commit + tag de uma versão nova (regras em `CLAUDE.md`).
  - *Desfazer:* apagar a pasta `.git` desativa o versionamento sem afetar o modpack.

### Distribuição

- Coleção da Steam Workshop **3858263270** (não listada, conta HeyLoki) com exatamente os 104 itens de `workshop_items`, sem nenhum dos 41 removidos. Conferida item a item contra o manifesto.
  - `steam_collection_id` no manifesto: a opção 1 do launcher abre a coleção ("Inscrever-se em todos") em vez das páginas de item uma a uma.
  - *Desfazer:* tirar `steam_collection_id` do manifesto volta ao modo antigo (páginas de 10 em 10 / `links_workshop.html`).
- `LEIA-ME_LUCAS.txt`: instalação resumida para quem só entra no mundo.
- Release `v1.0.0` no GitHub com `ModpackCoop-v1.0.0.zip` (gerado por `git archive` da tag: só arquivos versionados; sem saves, backups, logs ou mods).

### Testes feitos

O que foi testado está em `KNOWN_ISSUES.md` e `PERFORMANCE_REPORT.md`:

- Servidor e cliente sobem e o checksum passa.
- Criação de personagem com +30 pontos.
- Movimento, câmera 1ª e 3ª pessoa, porta e saque.
- Salvar, sair e reconectar com o mesmo personagem.
- FPS medido nos presets Equilibrado e Desempenho.

**Não testado:** 2 jogadores ao mesmo tempo, combate, armas de fogo e veículos.
