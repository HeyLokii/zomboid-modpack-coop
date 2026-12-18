# Changelog — ModpackCoop

Formato: cada mudança diz **o quê**, **por quê** e **como desfazer**.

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
