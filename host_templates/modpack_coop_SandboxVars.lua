SandboxVars = {
    VERSION = 6,
    -- Se mudares isto, também defines a opção avançada \Multiplicador de População\ nas Opções Avançadas de Zombies. Padrão = Normal
    -- 1 = Louca
    -- 2 = Muito Alta
    -- 3 = Alta
    -- 4 = Normal
    -- 5 = Baixa
    -- 6 = Nenhum
    Zombies = 4,
    -- Distribuição de zombies pelo mapa. Padrão = Zonas Urbanas
    -- 1 = Zonas Urbanas
    -- 2 = Uniforme
    Distribution = 1,
    -- Determina se é aplicada alguma randomização à distribuição dos zombies.
    ZombieVoronoiNoise = true,
    -- Frequência com que novos zombies são adicionados ao mundo. Padrão = Nenhuma
    -- 1 = Alta
    -- 2 = Normal
    -- 3 = Baixa
    -- 4 = Nenhuma
    ZombieRespawn = 4,
    -- Os zombies podem migrar para celas vazias.
    ZombieMigrate = true,
    -- Padrão = 1 Hora, 30 Minutos
    -- 1 = 15 Minutos
    -- 2 = 30 Minutos
    -- 3 = 1 Hora
    -- 4 = 1 Hora, 30 Minutos
    -- 5 = 2 Horas
    -- 6 = 3 Horas
    -- 7 = 4 Horas
    -- 8 = 5 Horas
    -- 9 = 6 Horas
    -- 10 = 7 Horas
    -- 11 = 8 Horas
    -- 12 = 9 Horas
    -- 13 = 10 Horas
    -- 14 = 11 Horas
    -- 15 = 12 Horas
    -- 16 = 13 Horas
    -- 17 = 14 Horas
    -- 18 = 15 Horas
    -- 19 = 16 Horas
    -- 20 = 17 Horas
    -- 21 = 18 Horas
    -- 22 = 19 Horas
    -- 23 = 20 Horas
    -- 24 = 21 Horas
    -- 25 = 22 Horas
    -- 26 = 23 Horas
    -- 27 = Tempo real
    DayLength = 4,
    StartYear = 1,
    -- Mês em que começa o jogo. Padrão = Julho
    -- 1 = Janeiro
    -- 2 = Fevereiro
    -- 3 = Março
    -- 4 = Abril
    -- 5 = Maio
    -- 6 = Junho
    -- 7 = Julho
    -- 8 = Agosto
    -- 9 = Setembro
    -- 10 = Outubro
    -- 11 = Novembro
    -- 12 = Dezembro
    StartMonth = 7,
    -- Dia do mês em que começa o jogo.
    StartDay = 9,
    -- Hora do dia que começa o jogo. Padrão = 9:00
    -- 1 = 7:00
    -- 2 = 9:00
    -- 3 = 12:00
    -- 4 = 14:00
    -- 5 = 17:00
    -- 6 = 21:00
    -- 7 = 0:00
    -- 8 = 2:00
    -- 9 = 5:00
    StartTime = 2,
    -- Determina se a hora do dia muda naturalmente ou se é sempre dia/noite. Padrão = Normal
    -- 1 = Normal
    -- 2 = Dia Infinito
    -- 3 = Noite Infinita
    DayNightCycle = 1,
    -- Determina se o clima muda ou permanece o mesmo. Padrão = Normal
    -- 1 = Normal
    -- 2 = Sem Condições Meterológicas
    -- 3 = Chuva Infinita
    -- 4 = Tempestade Infinita
    -- 5 = Neve Infinita
    -- 6 = Nevão Infinito
    ClimateCycle = 1,
    -- Determina se o nevoeiro acontece naturalmente, nunca ocorre ou está sempre presente. Padrão = Normal
    -- 1 = Normal
    -- 2 = Sem Nevoeiro
    -- 3 = Nevoeiro Infinito
    FogCycle = 1,
    -- Quanto tempo depois da data de início padrão (9 de julho de 1993) as canalizações (por ex., lavatório) deixam de ser recursos infinitos de água. Padrão = 0-30 Dias
    -- 1 = Instantâneo
    -- 2 = 0-30 Dias
    -- 3 = 0-2 Meses
    -- 4 = 0-6 Meses
    -- 5 = 0-1 Ano
    -- 6 = 0-5 Anos
    -- 7 = 2-6 Meses
    -- 8 = 6-12 Meses
    -- 9 = Desativado
    WaterShut = 2,
    -- Quanto tempo depois da data de início padrão (9 de julho de 1993) a eletricidade mundial para de funcionar. Padrão = 14 a 30 Dias
    -- 1 = Instantâneo
    -- 2 = 14 a 30 Dias
    -- 3 = 14 Dias a 2 Meses
    -- 4 = 14 Dias a 6 Meses
    -- 5 = 14 Dias a 1 Ano
    -- 6 = 14 Dias a 5 Anos
    -- 7 = 2 a 6 Meses
    -- 8 = 6 a 12 Meses
    -- 9 = Desativado
    ElecShut = 2,
    -- Duração das baterias do alarme depois da eletricidade se desligar. Padrão = 0-30 Dias
    -- 1 = Instantâneo
    -- 2 = 0-30 Dias
    -- 3 = 0-2 Meses
    -- 4 = 0-6 Meses
    -- 5 = 0-1 Ano
    -- 6 = 0-5 Anos
    AlarmDecay = 2,
    -- Quanto tempo depois da data de início padrão (9 de julho de 1993) as canalizações (por ex., lavatório) deixam de ser recursos infinitos de água. Mín.: -1 Máx.: 2147483647 Padrão: 14
    WaterShutModifier = 14,
    -- Quanto tempo depois da data de início padrão (9 de julho de 1993) a eletricidade mundial para de funcionar. Mín.: -1 Máx.: 2147483647 Padrão: 14
    ElecShutModifier = 14,
    -- Duração das baterias do alarme depois da eletricidade se desligar. Mín.: -1 Máx.: 2147483647 Padrão: 14
    AlarmDecayModifier = 14,
    -- Qualquer alimento que possa apodrecer ou estragar-se. Mín.: 0.00 Máx.: 4.00 Padrão: 0.80
    FoodLootNew = 0.8,
    -- Todos os outros itens que podem ser lidos, incluindo livros, panfletos e jornais. Mín.: 0.00 Máx.: 4.00 Padrão: 0.60
    LiteratureLootNew = 0.6,
    -- Livros que fornecem multiplicadores de XP para habilidades. Mín.: 0.00 Máx.: 4.00 Padrão: 0.60
    SkillBookLoot = 0.6,
    -- Itens que ensinam receitas. Mín.: 0.00 Máx.: 4.00 Padrão: 0.60
    RecipeResourceLoot = 0.6,
    -- Medicamentos, ligaduras e material de primeiros socorros. Mín.: 0.00 Máx.: 4.00 Padrão: 0.60
    MedicalLootNew = 0.6,
    -- Canas de Pesca, Tendas, equipamento de campismo, etc. Mín.: 0.00 Máx.: 4.00 Padrão: 0.60
    SurvivalGearsLootNew = 0.6,
    -- Alimentos enlatados e desidratados, bebidas. Mín.: 0.00 Máx.: 4.00 Padrão: 0.60
    CannedFoodLootNew = 0.6,
    -- Armas que não são ferramentas de outras categorias. Mín.: 0.00 Máx.: 4.00 Padrão: 0.60
    WeaponLootNew = 0.6,
    -- Também inclui acessórios de armas. Mín.: 0.00 Máx.: 4.00 Padrão: 1.20
    RangedWeaponLootNew = 1.2,
    -- Munição solta, caixas e carregadores. Mín.: 0.00 Máx.: 4.00 Padrão: 0.60
    AmmoLootNew = 0.6,
    -- Peças de veículos e as ferramentas necessárias para a sua instalação. Mín.: 0.00 Máx.: 4.00 Padrão: 0.60
    MechanicsLootNew = 0.6,
    -- Tudo o restante. Também afeta o forrageio de todos os itens em zonas de Cidade/Estrada. Mín.: 0.00 Máx.: 4.00 Padrão: 0.80
    OtherLootNew = 0.8,
    -- Todos os itens vestíveis que não sejam recipientes. Mín.: 0.00 Máx.: 4.00 Padrão: 0.60
    ClothingLootNew = 0.6,
    -- Mochilas e outros recipientes equipáveis/utilizáveis, por ex., estojos. Mín.: 0.00 Máx.: 4.00 Padrão: 0.60
    ContainerLootNew = 0.6,
    -- Chaves de edifícios/carros, porta-chaves e fechaduras. Mín.: 0.00 Máx.: 4.00 Padrão: 0.40
    KeyLootNew = 0.4,
    -- Cassetes VHS e CD. Mín.: 0.00 Máx.: 4.00 Padrão: 0.60
    MediaLootNew = 0.6,
    -- Itens Spiffo, peluches e outros itens de lembrança colecionáveis, por ex., fotografias. Mín.: 0.00 Máx.: 4.00 Padrão: 0.60
    MementoLootNew = 0.6,
    -- Itens que são utilizados na culinária, incluindo aqueles que podem ser armas (por ex., facas). Não incluem comida. Incluem itens utilizáveis e não utilizáveis. Mín.: 0.00 Máx.: 4.00 Padrão: 0.60
    CookwareLootNew = 0.6,
    -- Itens e armas que são utilizadas como ingredientes para fabricar ou construir. Esta categoria geral não inclui itens que pertencem a outras categorias, tais como utensílios de cozinha ou medicamentos. Não inclui Ferramentas. Mín.: 0.00 Máx.: 4.00 Padrão: 0.60
    MaterialLootNew = 0.6,
    -- Itens de armas que são utilizadas na agricultura animal e vegetal, tais como Sementes, Espátulas ou Pás. Mín.: 0.00 Máx.: 4.00 Padrão: 0.60
    FarmingLootNew = 0.6,
    -- Itens e armas que são Ferramentas que não se enquadram noutras categorias, tais como Mecânica ou Agricultura. Mín.: 0.00 Máx.: 4.00 Padrão: 0.60
    ToolLootNew = 0.6,
    -- <BHC> [!] É recomendado NÃO MUDAR isto. [!] <RGB:1,1,1>   Pode ser utilizado para ajustar o número de lançamentos feitos nos sistemas de saque quando o saque é recolocado. Não reduz o número de lançamentos abaixo de 1. Pode afetar negativamente o desempenho se estiver com valores altos. É recomendado não mudar isto. Mín.: 0.10 Máx.: 100.00 Padrão: 1.00
    RollsMultiplier = 1.0,
    -- Uma lista separada por vírgulas de tipos de itens que não são recolocados como saque normal.
    LootItemRemovalList = "",
    -- Se estiver ativado, os itens na Lista de Remoção de Itens de Saque, ou que têm a sua raridade no nível Nenhuma, não são gerados em histórias do mundo aleatórias.
    RemoveStoryLoot = false,
    -- Se estiver ativado, os itens na Lista de Remoção de Itens de Saque, ou que têm a sua raridade no nível Nenhuma, não são colocados nem se encontram em zombies.
    RemoveZombieLoot = false,
    -- Se for maior do que 0, a colocação de saque aumenta relativamente ao número de zombies próximos,  com o efeito multiplicado por este número. Mín.: 0 Máx.: 20 Padrão: 0
    ZombiePopLootEffect = 0,
    -- Mín.: 0.00 Máx.: 0.20 Padrão: 0.05
    InsaneLootFactor = 0.05,
    -- Mín.: 0.05 Máx.: 0.60 Padrão: 0.20
    ExtremeLootFactor = 0.2,
    -- Mín.: 0.20 Máx.: 1.00 Padrão: 0.60
    RareLootFactor = 0.6,
    -- Mín.: 0.60 Máx.: 2.00 Padrão: 1.00
    NormalLootFactor = 1.0,
    -- Mín.: 1.00 Máx.: 3.00 Padrão: 2.00
    CommonLootFactor = 2.0,
    -- Mín.: 2.00 Máx.: 4.00 Padrão: 3.00
    AbundantLootFactor = 3.0,
    -- A temperatura global. Padrão = Normal
    -- 1 = Muito Fria
    -- 2 = Fria
    -- 3 = Normal
    -- 4 = Quente
    -- 5 = Muito Quente
    Temperature = 3,
    -- Frequência da chuva. Padrão = Normal
    -- 1 = Muito Seco
    -- 2 = Seco
    -- 3 = Normal
    -- 4 = Chuvoso
    -- 5 = Muito Chuvoso
    Rain = 3,
    -- Número de dias até o sistema de erosão (que adiciona videiras, relva alta, árvores novas, etc., ao mundo) alcançar 100% de crescimento. Padrão = Lenta (200 Dias)
    -- 1 = Muito Rápida (20 Dias)
    -- 2 = Rápida (50 Dias)
    -- 3 = Normal (100 Dias)
    -- 4 = Lenta (200 Dias)
    -- 5 = Muito Lenta (500 Dias)
    ErosionSpeed = 4,
    -- Para obter uma Velocidade de Erosão personalizada. Zero corresponde ao uso da opção de Velocidade de Erosão. Máximo é 36.500 dias (aproximadamente 100 anos). Mín.: -1 Máx.: 36500 Padrão: 0
    ErosionDays = 0,
    -- A rapidez do crescimento das plantas. Padrão = Normal
    -- 1 = Muito Rápida
    -- 2 = Rápida
    -- 3 = Normal
    -- 4 = Lenta
    -- 5 = Muito Lenta
    Farming = 3,
    -- O tempo de decomposição da comida numa composteira. Padrão = 2 Semanas
    -- 1 = 1 Semana
    -- 2 = 2 Semanas
    -- 3 = 3 Semanas
    -- 4 = 4 Semanas
    -- 5 = 6 Semanas
    -- 6 = 8 Semanas
    -- 7 = 10 Semanas
    -- 8 = 12 Semanas
    CompostTime = 2,
    -- A rapidez com que a fome, sede e fadiga dos jogadores diminui. Padrão = Normal
    -- 1 = Muito Rápida
    -- 2 = Rápida
    -- 3 = Normal
    -- 4 = Lenta
    -- 5 = Muito Lenta
    StatsDecrease = 3,
    -- A abundância de itens encontrados no modo de Forrageio. Padrão = Normal
    -- 1 = Muito Pobre
    -- 2 = Pobre
    -- 3 = Normal
    -- 4 = Abundante
    -- 5 = Muito Abundante
    NatureAbundance = 3,
    -- Probabilidade do jogador ativar um alarme da casa depois de arrombar uma casa nova. Padrão = Ocasional
    -- 1 = Nunca
    -- 2 = Extremamente rara
    -- 3 = Rara
    -- 4 = Ocasional
    -- 5 = Frequente
    -- 6 = Muito frequente
    Alarm = 4,
    -- Frequência com que as portas das casas e edifícios estão trancadas quando são descobertos. Padrão = Muito Frequente
    -- 1 = Nunca
    -- 2 = Extremamente Rara
    -- 3 = Rara
    -- 4 = Ocasional
    -- 5 = Frequente
    -- 6 = Muito Frequente
    LockedHouses = 6,
    -- No momento da colocação, tens Batatas Fritas de Pacote, uma Garrafa de Água, uma Mochila Pequena, um Taco de Basebol e um Martelo.
    StarterKit = false,
    -- O valor nutricional da comida afeta o estado do jogador. Desativar isto impede o jogador de ganhar ou perder peso.
    Nutrition = true,
    -- Rapidez com que a comida se estraga, dentro ou fora do frigorífico. Padrão = Normal
    -- 1 = Muito Rápida
    -- 2 = Rápida
    -- 3 = Normal
    -- 4 = Lenta
    -- 5 = Muito Lenta
    FoodRotSpeed = 3,
    -- Eficácia do frigorífico em manter os alimentos frescos mais tempo. Padrão = Normal
    -- 1 = Muito Baixa
    -- 2 = Baixa
    -- 3 = Normal
    -- 4 = Alta
    -- 5 = Muito Alta
    -- 6 = Sem deterioração
    FridgeFactor = 3,
    -- Se for superior a 0, o saque não é recolocado em zonas que tenham sido visitadas dentro deste número de horas no jogo. Mín.: 0 Máx.: 2147483647 Padrão: 0
    SeenHoursPreventLootRespawn = 0,
    -- Se for superior a 0, após X horas, todos os recipientes nas cidades e parques de caravanas vão voltar a gerar saque. Para gerar saque, um recipiente tem de ter sido saqueado pelo menos uma vez. A nova geração de saque não é impactada pela visibilidade ou pelo saque subsequente. Mín.: 0 Máx.: 2147483647 Padrão: 0
    HoursForLootRespawn = 0,
    -- Os recipientes com um número de itens superior ou igual a esta definição não serão gerados de novo. Mín.: 0 Máx.: 2147483647 Padrão: 5
    MaxItemsForLootRespawn = 5,
    -- Os itens não serão gerados de novo em edifícios onde os jogadores construíram ou se barricaram.
    ConstructionPreventsLootRespawn = true,
    -- Uma lista separada por vírgulas de tipos de itens que serão removidos após HoursForWorldItemRemoval horas.
    WorldItemRemovalList = "Base.Hat, Base.Glasses, Base.Maggots, Base.Slug, Base.Slug2, Base.Snail, Base.Worm, Base.Dung_Mouse, Base.Dung_Rat",
    -- Número de horas desde que um item foi largado no chão até ser removido.  Os itens são removidos quando essa parte do mapa voltar a ser carregada.  Zero significa que não são removidos. Mín.: 0.00 Máx.: 2147483647.00 Padrão: 24.00
    HoursForWorldItemRemoval = 24.0,
    -- Se for verdadeiro, os itens que *não* estejam em WorldItemRemovalList serão removidos.
    ItemRemovalListBlacklistToggle = false,
    -- Quanto tempo após o final do mundo começa. Afeta o início da erosão do mundo e a deterioração da comida. Não afeta a data de início. Padrão = 0
    -- 1 = 0
    -- 2 = 1
    -- 3 = 2
    -- 4 = 3
    -- 5 = 4
    -- 6 = 5
    -- 7 = 6
    -- 8 = 7
    -- 9 = 8
    -- 10 = 9
    -- 11 = 10
    -- 12 = 11
    -- 13 = 12
    TimeSinceApo = 1,
    -- Quanta água perdem as plantas por dia e a sua capacidade de evitar doenças. Padrão = Normal
    -- 1 = Muito Alta
    -- 2 = Alta
    -- 3 = Normal
    -- 4 = Baixa
    -- 5 = Muito Baixa
    PlantResilience = 3,
    -- O rendimento das plantas quando colhidas. Padrão = Normal
    -- 1 = Muito Fraca
    -- 2 = Fraca
    -- 3 = Normal
    -- 4 = Abundante
    -- 5 = Muito Abundante
    PlantAbundance = 3,
    -- Recuperação do cansaço após realizar ações. Padrão = Normal
    -- 1 = Muito Rápida
    -- 2 = Rápida
    -- 3 = Normal
    -- 4 = Lenta
    -- 5 = Muito Lenta
    EndRegen = 3,
    -- A regularidade com que um helicóptero sobrevoa a Zona do Evento. Padrão = Uma vez
    -- 1 = Nunca
    -- 2 = Uma vez
    -- 3 = Ocasional
    -- 4 = Frequente
    Helicopter = 2,
    -- Frequência de ocorrência de eventos meta que atraem zombies, como disparos distantes. Padrão = Ocasional
    -- 1 = Nunca
    -- 2 = Ocasional
    -- 3 = Frequente
    MetaEvent = 2,
    -- Frequência dos eventos durante o sono do jogador, tais como pesadelos. Padrão = Nunca
    -- 1 = Nunca
    -- 2 = Ocasional
    -- 3 = Frequente
    SleepingEvent = 1,
    -- O combustível consumido por geradores por hora no jogo. Mín.: 0.00 Máx.: 100.00 Padrão: 0.10
    GeneratorFuelConsumption = 0.1,
    -- A hipótese de surgirem geradores elétricos no mapa. Padrão = Rara
    -- 1 = Nenhuma (não recomendado)
    -- 2 = Inacreditavelmente Rara
    -- 3 = Extremamente Rara
    -- 4 = Rara
    -- 5 = Normal
    -- 6 = Comum
    -- 7 = Abundante
    GeneratorSpawning = 4,
    -- A frequência de um mapa saqueado ter notas escritas por um sobrevivente falecido. Padrão = Ocasional
    -- 1 = Nunca
    -- 2 = Extremamente Rara
    -- 3 = Rara
    -- 4 = Ocasional
    -- 5 = Frequente
    -- 6 = Muito Frequente
    AnnotatedMapChance = 4,
    -- Adiciona pontos gratuitos na criação da personagem. Mín.: -100 Máx.: 100 Padrão: 0
    CharacterFreePoints = 30,
    -- Dá pontos extra às construções feitas pelo jogador,  de forma a serem mais resistentes aos danos dos zombies. Padrão = Normal
    -- 1 = Muito Baixa
    -- 2 = Baixa
    -- 3 = Normal
    -- 4 = Alta
    -- 5 = Muito Alta
    ConstructionBonusPoints = 3,
    -- O nível de iluminação ambiente à noite. Padrão = Normal
    -- 1 = Breu
    -- 2 = Escuro
    -- 3 = Normal
    -- 4 = Claro
    NightDarkness = 3,
    -- O tempo desde o anoitecer ao amanhecer. Padrão = Normal
    -- 1 = Sempre de Noite
    -- 2 = Longa
    -- 3 = Normal
    -- 4 = Curta
    -- 5 = Sempre de Dia
    NightLength = 3,
    -- Define se os sobreviventes podem partir membros devido a impactos, danos causados por zombies, quedas, etc.
    BoneFracture = true,
    -- O impacto dos ferimentos no teu corpo e o tempo de regeneração. Padrão = Normal
    -- 1 = Baixa
    -- 2 = Normal
    -- 3 = Alta
    InjurySeverity = 2,
    -- O tempo, em horas, até os cadáveres de zombies desaparecerem do mundo.  Se estiver no zero, não aparecem larvas nos cadáveres. Mín.: -1.00 Máx.: 2147483647.00 Padrão: 216.00
    HoursForCorpseRemoval = 216.0,
    -- Define o impacto que os corpos em decomposição têm na saúde e emoções do jogador. Padrão = Normal
    -- 1 = Nenhum
    -- 2 = Baixo
    -- 3 = Normal
    -- 4 = Alto
    -- 5 = Doido
    DecayingCorpseHealthImpact = 3,
    -- Define se os zombies vivos próximos têm o mesmo impacto na saúde e emoções do jogador.
    ZombieHealthImpact = false,
    -- A quantidade de sangue que esguicha para o chão e paredes devido a ferimentos. Padrão = Normal
    -- 1 = Nenhum
    -- 2 = Baixo
    -- 3 = Normal
    -- 4 = Alto
    -- 5 = Brutal
    BloodLevel = 3,
    -- Define a velocidade com que a roupa se suja, desgasta e ensanguenta. Padrão = Normal
    -- 1 = Desativada
    -- 2 = Lenta
    -- 3 = Normal
    -- 4 = Rápida
    ClothingDegradation = 3,
    -- Define se os incêndios se propagam.
    FireSpread = true,
    -- Dias no jogo até a comida podre ser removida do mapa.  Se for -1, significa que a comida podre nunca é removida. Mín.: -1 Máx.: 2147483647 Padrão: -1
    DaysForRottenFoodRemoval = -1,
    -- Se estiverem ativados, os geradores trabalham em mosaicos exteriores.  Por exemplo, permite ligar bombas de gasolina.
    AllowExteriorGenerator = true,
    -- Intensidade máxima de nevoeiro. Padrão = Normal
    -- 1 = Normal
    -- 2 = Moderada
    -- 3 = Baixa
    -- 4 = Nenhuma
    MaxFogIntensity = 1,
    -- Intensidade máxima de chuva. Padrão = Normal
    -- 1 = Normal
    -- 2 = Moderada
    -- 3 = Baixa
    MaxRainFxIntensity = 1,
    -- Define se a neve acumula no chão.  Se estiver desativado, a neve continua a ser visível na vegetação e telhados.
    EnableSnowOnGround = true,
    -- Define se a luta corpo a corpo perturba o movimento.
    AttackBlockMovements = true,
    -- A probabilidade de encontrar edifícios aleatórios no mapa, como casas queimadas  que contenham saque ou cadáveres). Padrão = Rara
    -- 1 = Nunca
    -- 2 = Extremamente Rara
    -- 3 = Rara
    -- 4 = Ocasional
    -- 5 = Frequente
    -- 6 = Muito frequente
    -- 7 = Tenta Sempre
    SurvivorHouseChance = 3,
    -- A probabilidade de surgirem histórias de estrada, como cortes na estrada. Padrão = Rara
    -- 1 = Nunca
    -- 2 = Extremamente Rara
    -- 3 = Rara
    -- 4 = Ocasional
    -- 5 = Frequente
    -- 6 = Muito frequente
    -- 7 = Tenta Sempre
    VehicleStoryChance = 3,
    -- A probabilidade de surgirem histórias em zonas específicas do mapa, como em acampamentos numa floresta. Padrão = Rara
    -- 1 = Nunca
    -- 2 = Extremamente Rara
    -- 3 = Rara
    -- 4 = Ocasional
    -- 5 = Frequente
    -- 6 = Muito frequente
    -- 7 = Tenta Sempre
    ZoneStoryChance = 3,
    -- Permite selecionar qualquer peça de roupa no jogo durante a personalização de personagens
    AllClothesUnlocked = false,
    -- Define se a água contaminada tem um sinal de aviso.
    EnableTaintedWaterText = true,
    -- Define se os veículos aparecem.
    EnableVehicles = true,
    -- Define com que frequência são encontrados carros no mapa. Padrão = Baixa
    -- 1 = Nenhuma
    -- 2 = Muito Baixa
    -- 3 = Baixa
    -- 4 = Normal
    -- 5 = Alta
    CarSpawnRate = 3,
    -- Ruído do motor geral para os zombies. Mín.: 0.00 Máx.: 100.00 Padrão: 1.00
    ZombieAttractionMultiplier = 1.0,
    -- Define se os veículos encontrados estão trancados, precisam de chave para arrancar, etc.
    VehicleEasyUse = false,
    -- Define o nível de gasolina nos depósito dos veículos encontrados. Padrão = Pouca
    -- 1 = Muito Pouca
    -- 2 = Pouca
    -- 3 = Normal
    -- 4 = Muita
    -- 5 = Bastante
    -- 6 = Cheio
    InitialGas = 2,
    -- Se estiver ativado, as bombas de gasolina nunca ficam sem combustível
    FuelStationGasInfinite = false,
    -- A quantidade mínima de gasolina que pode surgir em bombas de gasolina. Ativa a caixa Avançado abaixo para usar uma quantidade personalizada. Mín.: 0.00 Máx.: 1.00 Padrão: 0.00
    FuelStationGasMin = 0.0,
    -- A quantidade máxima de gasolina que pode surgir em bombas de gasolina. Ativa a caixa Avançado abaixo para usar uma quantidade personalizada. Mín.: 0.00 Máx.: 1.00 Padrão: 0.80
    FuelStationGasMax = 0.8,
    -- A probabilidade inicial, em percentagem, de bombas de gasolina individuais não terem combustível. Mín.: 0 Máx.: 100 Padrão: 20
    FuelStationGasEmptyChance = 20,
    -- A probabilidade de carros estarem trancados Padrão = Ocasional
    -- 1 = Nunca
    -- 2 = Extremamente Rara
    -- 3 = Rara
    -- 4 = Ocasional
    -- 5 = Frequente
    -- 6 = Muito frequente
    LockedCar = 4,
    -- Quanto combustível consomem os veículos. Mín.: 0.00 Máx.: 100.00 Padrão: 1.00
    CarGasConsumption = 1.0,
    -- Estado geral dos veículos descobertos. Padrão = Normal
    -- 1 = Muito Baixo
    -- 2 = Baixo
    -- 3 = Normal
    -- 4 = Alto
    -- 5 = Muito Alto
    CarGeneralCondition = 3,
    -- Os danos sofridos por veículos em acidentes. Padrão = Normal
    -- 1 = Muito Baixo
    -- 2 = Baixo
    -- 3 = Normal
    -- 4 = Alto
    -- 5 = Muito Alto
    CarDamageOnImpact = 3,
    -- Danos sofridos pelo jogador numa colisão. Padrão = Nenhum
    -- 1 = Nenhum
    -- 2 = Baixos
    -- 3 = Normal
    -- 4 = Altos
    -- 5 = Muito Altos
    DamageToPlayerFromHitByACar = 1,
    -- Define se os engarrafamentos de carros destruídos  aparecem em estradas principais.
    TrafficJam = true,
    -- Define a frequência de veículos descobertos com alarmes ativos. Padrão = Rara
    -- 1 = Nunca
    -- 2 = Extremamente Rara
    -- 3 = Rara
    -- 4 = Ocasional
    -- 5 = Frequente
    -- 6 = Muito Frequente
    CarAlarm = 3,
    -- Define se o jogador pode sofrer danos num acidente de carro.
    PlayerDamageFromCrash = true,
    -- Quantas horas no jogo é que uma sirene demora a silenciar-se. Mín.: 0.00 Máx.: 168.00 Padrão: 0.00
    SirenShutoffHours = 0.0,
    -- A probabilidade de encontrar veículos com gasolina no depósito. Padrão = Normal
    -- 1 = Baixa
    -- 2 = Normal
    -- 3 = Alta
    ChanceHasGas = 2,
    -- Define se o jogador pode descobrir um carro que foi mantido e cuidado  após o início da infeção Knox. Padrão = Baixa
    -- 1 = Nenhum
    -- 2 = Baixa
    -- 3 = Normal
    -- 4 = Alta
    RecentlySurvivorVehicles = 2,
    -- Define se certas armas de luta corpo a corpo podem atingir vários zombies com um golpe.
    MultiHitZombies = false,
    -- Hipótese de sofrer uma mordida quando um zombie ataca por trás. Padrão = Alta
    -- 1 = Baixa
    -- 2 = Média
    -- 3 = Alta
    RearVulnerability = 3,
    -- Define se os zombies seguem o som das sirenes dos veículos.
    SirenEffectsZombies = true,
    -- Velocidade da redução das estatísticas dos animais (fome, sede, etc.). Padrão = Normal
    -- 1 = Extremamente Rápida
    -- 2 = Muito Rápida
    -- 3 = Rápida
    -- 4 = Normal
    -- 5 = Lenta
    -- 6 = Muito Lenta
    AnimalStatsModifier = 4,
    -- Velocidade da redução das estatísticas meta dos animais (fome, sede, etc.). Padrão = Normal
    -- 1 = Extremamente Rápida
    -- 2 = Muito Rápida
    -- 3 = Rápida
    -- 4 = Normal
    -- 5 = Lenta
    -- 6 = Muito Lenta
    AnimalMetaStatsModifier = 4,
    -- Duração do tempo de gestação dos animais até ao parto. Padrão = Normal
    -- 1 = Extremamente Rápida
    -- 2 = Muito Rápida
    -- 3 = Rápida
    -- 4 = Normal
    -- 5 = Lenta
    -- 6 = Muito Lenta
    AnimalPregnancyTime = 4,
    -- Velocidade do envelhecimento dos animais. Padrão = Normal
    -- 1 = Extremamente Rápida
    -- 2 = Muito Rápida
    -- 3 = Rápida
    -- 4 = Normal
    -- 5 = Lenta
    -- 6 = Muito Lenta
    AnimalAgeModifier = 4,
    -- Padrão = Normal
    -- 1 = Extremamente Rápida
    -- 2 = Muito Rápida
    -- 3 = Rápida
    -- 4 = Normal
    -- 5 = Lenta
    -- 6 = Muito Lenta
    AnimalMilkIncModifier = 4,
    -- Padrão = Normal
    -- 1 = Extremamente Rápida
    -- 2 = Muito Rápida
    -- 3 = Rápida
    -- 4 = Normal
    -- 5 = Lenta
    -- 6 = Muito Lenta
    AnimalWoolIncModifier = 4,
    -- A probabilidade de encontrar animais em quintas. Padrão = Frequente
    -- 1 = Nunca
    -- 2 = Extremamente Rara
    -- 3 = Rara
    -- 4 = Ocasional
    -- 5 = Frequente
    -- 6 = Muito Frequente
    -- 7 = Sempre
    AnimalRanchChance = 5,
    -- O número de horas de crescimento da relva após ser  comida por um animal ou cortada pelo jogador. Mín.: 1 Máx.: 9999 Padrão: 240
    AnimalGrassRegrowTime = 240,
    -- Define se uma raposa meta (ou seja, não visível no jogo) pode atacar  as tuas galinhas se a porta do galinheiro estiver aberta durante a noite.
    AnimalMetaPredator = false,
    -- Define se os animais com época de acasalamento a respeitam.  Caso contrário, podem reproduzir-se/pôr ovos todo o ano.
    AnimalMatingSeason = true,
    -- Duração do tempo de chocagem dos ovos até eclodirem. Padrão = Normal
    -- 1 = Extremamente Rápida
    -- 2 = Muito Rápida
    -- 3 = Rápida
    -- 4 = Normal
    -- 5 = Lenta
    -- 6 = Muito Lenta
    AnimalEggHatch = 4,
    -- Se estiver ativado, os chamamentos dos animais atraem zombies nas proximidades.
    AnimalSoundAttractZombies = true,
    -- A probabilidade de os animais deixarem pegadas. Padrão = Ocasional
    -- 1 = Nunca
    -- 2 = Extremamente rara
    -- 3 = Rara
    -- 4 = Ocasional
    -- 5 = Frequente
    -- 6 = Muito frequente
    AnimalTrackChance = 4,
    -- A probabilidade de criar um trilho para os animais serem caçados. Padrão = Ocasional
    -- 1 = Nunca
    -- 2 = Extremamente rara
    -- 3 = Rara
    -- 4 = Ocasional
    -- 5 = Frequente
    -- 6 = Muito frequente
    AnimalPathChance = 4,
    -- A frequência e intensidade de ratazanas, por exemplo, em edifícios infetados. Mín.: 0 Máx.: 50 Padrão: 25
    MaximumRatIndex = 25,
    -- Dias até alcançar o Índice Máximo de Pragas. Mín.: 0 Máx.: 365 Padrão: 90
    DaysUntilMaximumRatIndex = 90,
    -- Se um objeto de multimédia não tiver sido lido ou visto na totalidade, esta definição termina se é apresentado na totalidade, apresentado como \???\ ou completamente oculto. Padrão = Completamente oculto
    -- 1 = Apresentado na totalidade
    -- 2 = Apresentado como ???
    -- 3 = Completamente oculto
    MetaKnowledge = 3,
    -- Se estiver ativado, é possível ver quaisquer receitas que podem ser feitas numa estação, mesmo que não as tenhas aprendido ainda.
    SeeNotLearntRecipe = true,
    -- Se um edifício tiver mais do que esta quantidade de divisões, não será saqueado. Mín.: 0 Máx.: 200 Padrão: 50
    MaximumLootedBuildingRooms = 50,
    -- Define se é possível envenenar comida. Padrão = Verdadeiro
    -- 1 = Verdadeiro
    -- 2 = Falso
    -- 3 = Só o envenenamento por lixívia está desativado
    EnablePoisoning = 1,
    -- Define se/quando são colocadas larvas nos cadáveres. Padrão = Dentro e à Volta dos Corpos
    -- 1 = Dentro e à Volta dos Corpos
    -- 2 = Só Dentro dos Corpos
    -- 3 = Nunca
    MaggotSpawn = 1,
    -- Quanto mais alto for o valor, mais tempo duram as lâmpadas até se fundirem.  Se for 0, nunca se fundem.  Não tem efeito em faróis de veículos. Mín.: 0.00 Máx.: 1000.00 Padrão: 2.00
    LightBulbLifespan = 2.0,
    -- A abundância de peixe em rios e lagos. Padrão = Fraca
    -- 1 = Muito Fraca
    -- 2 = Fraca
    -- 3 = Normal
    -- 4 = Abundante
    -- 5 = Muito Abundante
    FishAbundance = 2,
    -- Quando uma habilidade está neste nível ou acima, a televisão/cassetes/outra multimédia  não dão EXP. Mín.: 0 Máx.: 10 Padrão: 3
    LevelForMediaXPCutoff = 3,
    -- Quando uma habilidade está neste nível ou acima, a destruição de mobília não dá EXP para a habilidade relevante. Não se aplica a Eletricidade. Mín.: 0 Máx.: 10 Padrão: 0
    LevelForDismantleXPCutoff = 0,
    -- O número de dias até que as manchas de sangue antigas sejam removidas. A remoção ocorre quando são carregados pedaços de mapa. Zero significa que nunca desaparecem. Mín.: 0 Máx.: 365 Padrão: 0
    BloodSplatLifespanDays = 0,
    -- O número de dias até ser possível beneficiar de ler itens de literatura já lidos. Mín.: 1 Máx.: 365 Padrão: 45
    LiteratureCooldown = 45,
    -- Define se há um rendimento decrescente nos pontos de atributos bónus provenientes da seleção de vários atributos negativos. Padrão = Nenhuma
    -- 1 = Nenhuma
    -- 2 = Penalidade de 1 ponto por cada 3 atributos negativos selecionados
    -- 3 = Penalidade de 1 ponto por cada 2 atributos negativos selecionados
    -- 4 = Penalidade de 1 ponto por cada atributo negativo selecionado após o primeiro
    NegativeTraitsPenalty = 1,
    -- O número de minutos no jogo que demora a ler uma página de um livro de habilidades. Mín.: 0.00 Máx.: 60.00 Padrão: 2.00
    MinutesPerPage = 2.0,
    -- Quando está ativado, as plantações e ervas que crescem dentro de edifícios vão morrer. Não afeta plantas domésticas.
    KillInsideCrops = true,
    -- Quando está ativado, o crescimento de plantas é afetado pelas estações.
    PlantGrowingSeasons = true,
    -- <BHC> [!] NÃO é recomendado modificar isto. Isto pode resultar em problemas de desempenho. [!] <RGB:1,1,1>   Quando está ativado, é possível colocar terra e é possível praticar agricultura em outros locais para além do solo.
    PlaceDirtAboveground = false,
    -- A rapidez do crescimento das plantas. Mín.: 0.10 Máx.: 100.00 Padrão: 1.00
    FarmingSpeedNew = 1.0,
    -- A abundância das colheitas. Mín.: 0.10 Máx.: 10.00 Padrão: 1.00
    FarmingAmountNew = 1.0,
    -- A probabilidade de encontrar edifícios já saqueados. Ativa a caixa Avançado abaixo para usar um número personalizado. Mín.: 0 Máx.: 200 Padrão: 25
    MaximumLooted = 25,
    -- Dias até alcançar a Probabilidade Máxima de Edifícios Saqueados. Mín.: 0 Máx.: 3650 Padrão: 90
    DaysUntilMaximumLooted = 90,
    -- A probabilidade de encontrar edifícios rurais já saqueados. Ativa a caixa Avançado abaixo para usar um número personalizado. Mín.: 0.00 Máx.: 2.00 Padrão: 0.50
    RuralLooted = 0.5,
    -- A quantidade máxima de saque que não é colocado quando são alcançados os Dias Até Saque Reduzido Máximo. Ativa a caixa Avançado abaixo para usar uma percentagem exata. Mín.: 0 Máx.: 100 Padrão: 20
    MaximumDiminishedLoot = 20,
    -- Dias até ser alcançado o saque reduzido máximo. Mín.: 0 Máx.: 3650 Padrão: 3650
    DaysUntilMaximumDiminishedLoot = 3650,
    -- Funciona como multiplicador no esforço muscular de brandir armas ou carregar fardos pesados. Mín.: 0.00 Máx.: 10.00 Padrão: 0.70
    MuscleStrainFactor = 0.7,
    -- Funciona como multiplicador no desconforto de usar itens desgastados. Mín.: 0.00 Máx.: 10.00 Padrão: 0.80
    DiscomfortFactor = 0.8,
    -- Se for maior do que zero, são sofridos danos devido a infeções de feridas sérias. Mín.: 0.00 Máx.: 10.00 Padrão: 1.00
    WoundInfectionFactor = 1.0,
    -- Se estiver ativado, a roupa com tons aleatórios não será escura ao ponto de ser preta.
    NoBlackClothes = true,
    -- Desativa as probabilidades de falhar quando estás a trepar cordas de lençol ou escalar muros.
    EasyClimbing = false,
    -- O número máximo de horas de combustível que pode ser colocado numa fogueira, forno a lenha, etc. Mín.: 1 Máx.: 168 Padrão: 8
    MaximumFireFuelHours = 8,
    -- Substitui a mecânica de probabilidade de acertar com cálculos de probabilidade de causar dano.  Este modo prioriza a mira dos jogadores. Padrão = Apenas Zombies
    -- 1 = Desativado
    -- 2 = Apenas Zombies
    -- 3 = Todos os tipos de alvo
    FirearmUseDamageChance = 2,
    -- Multiplicador para a distância à qual os zombies conseguem ouvir tiros. Mín.: 0.20 Máx.: 2.00 Padrão: 1.00
    FirearmNoiseMultiplier = 1.0,
    -- Multiplicador de probabilidade de encravamento de arma. Se for 0, o encravamento é desativado. Mín.: 0.00 Máx.: 10.00 Padrão: 1.00
    FirearmJamMultiplier = 1.0,
    -- Multiplicador de efeitos Humor que afeta a probabilidade de acertar. Se for 0, a penalidade de Humor é desativada. Mín.: 0.00 Máx.: 10.00 Padrão: 1.00
    FirearmMoodleMultiplier = 1.0,
    -- Multiplicador dos efeitos do clima, tais como vento, chuva e nevoeiro, na probabilidade de acertar. Se for 0, os efeitos do clima são desativados. Mín.: 0.00 Máx.: 10.00 Padrão: 1.00
    FirearmWeatherMultiplier = 1.0,
    -- Ativar para que acessórios de cabeça, como máscaras de soldadura, afetem a probabilidade de acerto
    FirearmHeadGearEffect = true,
    -- Probabilidade de transformar um pavimento de terra batida num chão de barro. Aplicável a lagos. Mín.: 0.00 Máx.: 1.00 Padrão: 0.05
    ClayLakeChance = 0.05,
    -- Probabilidade de transformar um pavimento de terra batida num chão de barro. Aplicável a rios. Mín.: 0.00 Máx.: 1.00 Padrão: 0.05
    ClayRiverChance = 0.05,
    -- Mín.: 1 Máx.: 100 Padrão: 20
    GeneratorTileRange = 20,
    -- A quantos andares acima e abaixo um gerador consegue fornecer eletricidade. Mín.: 1 Máx.: 15 Padrão: 3
    GeneratorVerticalPowerRange = 3,
    Basement = {
        -- Define a frequência de colocação de caves em locais aleatórios. Padrão = Ocasional
        -- 1 = Nunca
        -- 2 = Extremamente Rara
        -- 3 = Rara
        -- 4 = Ocasional
        -- 5 = Frequente
        -- 6 = Muito Frequente
        -- 7 = Sempre
        SpawnFrequency = 4,
    },
    Map = {
        -- Se estiver ativado, é visível uma janela com um minimapa.
        AllowMiniMap = false,
        -- Se estiver ativado, é possível aceder ao mapa do mundo.
        AllowWorldMap = true,
        -- Se estiver ativado, o mapa do mundo está preenchido na totalidade no início do jogo.
        MapAllKnown = false,
        -- Se estiver ativado, os mapas só podem ser lidos se houver uma fonte de luz.
        MapNeedsLight = true,
    },
    ZombieLore = {
        -- Velocidade de movimento dos zombies. Padrão = Aleatório
        -- 1 = Corredores
        -- 2 = Desajeitados Rápidos
        -- 3 = Desajeitados
        -- 4 = Aleatório
        Speed = 4,
        -- Se a Velocidade Aleatória estiver ativada, controla a percentagem de zombies Corredores. Ativa a caixa Avançado abaixo para usar uma percentagem personalizada. Mín.: 0 Máx.: 100 Padrão: 0
        SprinterPercentage = 0,
        -- O dano causado pelos zombies nos ataques. Padrão = Normal
        -- 1 = Sobre-humano
        -- 2 = Normal
        -- 3 = Fraco
        -- 4 = Aleatório
        Strength = 2,
        -- A dificuldade em eliminar um zombie. Padrão = Aleatório
        -- 1 = Robusto
        -- 2 = Normal
        -- 3 = Frágil
        -- 4 = Aleatório
        Toughness = 4,
        -- Transmissão do vírus Knox. Padrão = Sangue e Saliva
        -- 1 = Sangue e Saliva
        -- 2 = Só Saliva
        -- 3 = Toda a Gente está Infetada
        -- 4 = Nenhum
        Transmission = 1,
        -- A velocidade do efeito da infeção. Padrão = 2-3 Dias
        -- 1 = Instantânea
        -- 2 = 0-30 Segundos
        -- 3 = 0-1 Minutos
        -- 4 = 0-12 Horas
        -- 5 = 2-3 Dias
        -- 6 = 1-2 Semanas
        -- 7 = Nunca
        Mortality = 5,
        -- A rapidez com que os cadáveres se transformam em zombies. Padrão = 0-1 Minutos
        -- 1 = Instantâneo
        -- 2 = 0-30 Segundos
        -- 3 = 0-1 Minutos
        -- 4 = 0-12 Horas
        -- 5 = 2-3 Dias
        -- 6 = 1-2 Semanas
        Reanimate = 3,
        -- Inteligência dos zombies. Padrão = Navegação Básica
        -- 1 = Navegar e Usar Portas
        -- 2 = Navegar
        -- 3 = Navegação Básica
        -- 4 = Aleatório
        Cognition = 3,
        -- Mín.: 0 Máx.: 100 Padrão: 0
        DoorOpeningPercentage = 0,
        -- A frequência com que os zombies podem rastejar para debaixo de veículos estacionados. Padrão = Frequente
        -- 1 = Apenas Rastejantes
        -- 2 = Extremamente rara
        -- 3 = Rara
        -- 4 = Ocasional
        -- 5 = Frequente
        -- 6 = Muito frequente
        -- 7 = Sempre
        CrawlUnderVehicle = 5,
        -- Duração do tempo que zombies se lembram dos jogadores após os verem ou ouvirem. Padrão = Normal
        -- 1 = Longa
        -- 2 = Normal
        -- 3 = Curta
        -- 4 = Nenhuma
        -- 5 = Aleatório
        -- 6 = Aleatoriedade entre Normal e Nenhuma
        Memory = 2,
        -- Raio de visão dos zombies. Padrão = Aleatoriedade entre Normal e Fraca
        -- 1 = Águia
        -- 2 = Normal
        -- 3 = Fraca
        -- 4 = Aleatório
        -- 5 = Aleatoriedade entre Normal e Fraca
        Sight = 5,
        -- Raio de audição dos zombies. Padrão = Aleatoriedade entre Normal e Fraca
        -- 1 = Muito Precisa
        -- 2 = Normal
        -- 3 = Fraca
        -- 4 = Aleatório
        -- 5 = Aleatoriedade entre Normal e Fraca
        Hearing = 5,
        -- Ativa a nova mecânica de furtividade avançada que permite esconder dos zombies atrás de carros, tem em consideração os atributos e o clima e muito mais.
        SpottedLogic = true,
        -- Define se os zombies que não viram/ouviram o jogador podem atacar portas e construções enquanto vagueiam.
        ThumpNoChasing = false,
        -- Define se os zombies podem destruir as construções e defesas do jogador.
        ThumpOnConstruction = true,
        -- Define se os zombies são mais ativos durante o dia ou durante a noite.  Zombies ativos vão utilizar a velocidade da definição de Velocidade.  Zombies inativos vão ser mais lentos e tendem a não perseguir o jogador. Padrão = Ambas
        -- 1 = Ambas
        -- 2 = Noturna
        -- 3 = Diurna
        ActiveOnly = 1,
        -- Define se os zombies acionam alarmes de casas quando partem janelas e portas.
        TriggerHouseAlarm = true,
        -- Define se é possível vários zombies arrastarem e matarem o jogador.  Depende da força dos zombies.
        ZombiesDragDown = true,
        -- Define se os zombies rastejantes perto do jogador contribuem para a probabilidade de ser puxado e morto por um grupo de zombies.
        ZombiesCrawlersDragDown = false,
        -- Define se os zombies têm possibilidade de investir contra ti após treparem uma vedação ou através de uma janela se estiveres muito perto.
        ZombiesFenceLunge = true,
        -- Serve de multiplicador para determinar a eficácia da blindagem usada pelos zombies. Mín.: 0.00 Máx.: 100.00 Padrão: 2.00
        ZombiesArmorFactor = 2.0,
        -- A percentagem máxima de defesa fornecida por blindagens aos zombies. Mín.: 0 Máx.: 100 Padrão: 85
        ZombiesMaxDefense = 85,
        -- Probabilidade de ter uma arma aleatória associada. Mín.: 0 Máx.: 100 Padrão: 6
        ChanceOfAttachedWeapon = 6,
        -- Quantidade de dano de queda sofrido pelos zombies quando caem de grandes alturas. Mín.: 0.00 Máx.: 100.00 Padrão: 1.00
        ZombiesFallDamage = 1.0,
        -- Define se alguns zombies aparentemente mortos podem reanimar e atacar o jogador. Padrão = Zombies do Mundo
        -- 1 = Zombies do Mundo
        -- 2 = Zombies do Mundo e de Combate
        -- 3 = Nunca
        DisableFakeDead = 1,
        -- Os zombies não são colocados na mesma área dos jogadores. Padrão = Dentro e à volta do edifício
        -- 1 = Dentro e à volta do edifício
        -- 2 = Dentro do edifício
        -- 3 = Dentro da divisão
        -- 4 = Os zombies podem ser colocados em qualquer lugar
        PlayerSpawnZombieRemoval = 1,
        -- Quantos zombies são necessários para danificar uma vedação alta. Mín.: -1 Máx.: 100 Padrão: 25
        FenceThumpersRequired = 25,
        -- O quão rápido os zombies danificam as vedações. Mín.: 0.01 Máx.: 100.00 Padrão: 1.00
        FenceDamageMultiplier = 1.0,
    },
    ZombieConfig = {
        -- Definido pela opção de população \Contagem de Zombies\ ou por um número personalizado. Louca = 2,5, Muito Alta = 1,6, Alta = 1,2, Normal = 0,65, Baixa = 0,15, Nenhuma = 0,0. Mín.: 0.00 Máx.: 4.00 Padrão: 0.65
        PopulationMultiplier = 0.75,
        -- Multiplicador da população de zombies desejada no início do jogo. Louca = 3,0, Muito Alta = 2,0, Alta = 1,5, Normal = 1,0, Baixa = 0,5, Nenhuma = 0,0. Mín.: 0.00 Máx.: 4.00 Padrão: 1.00
        PopulationStartMultiplier = 1.0,
        -- Multiplicador da população de zombies desejada no dia de pico. Louca = 3,0, Muito Alta = 2,0, Alta = 1,5, Normal = 1,0, Baixa = 0,5, Nenhuma = 0,0. Mín.: 0.00 Máx.: 4.00 Padrão: 1.50
        PopulationPeakMultiplier = 1.5,
        -- O dia em que a população atinge o seu pico. Mín.: 1 Máx.: 365 Padrão: 28
        PopulationPeakDay = 28,
        -- As horas que têm de passar para os zombies serem recolocados numa cela. Se for zero, a recolocação está desativada. Mín.: 0.00 Máx.: 8760.00 Padrão: 0.00
        RespawnHours = 72.0,
        -- As horas que um pedaço tem de ficar oculto até que os zombies possam ser aí recolocados. Mín.: 0.00 Máx.: 8760.00 Padrão: 0.00
        RespawnUnseenHours = 0.0,
        -- A fração da população desejada de uma célula que pode ser recolocada a cada Hora de Recolocação. Mín.: 0.00 Máx.: 1.00 Padrão: 0.00
        RespawnMultiplier = 0.1,
        -- As horas que têm de passar até aos zombies emigrarem  para partes vazias da mesma cela. Se for zero, a migração está desativada. Mín.: 0.00 Máx.: 8760.00 Padrão: 12.00
        RedistributeHours = 12.0,
        -- A distância que um zombie tenta caminhar em direção ao último som ouvido. Mín.: 10 Máx.: 1000 Padrão: 100
        FollowSoundDistance = 100,
        -- Tamanho dos grupos formados por zombies reais se estiverem inativos. Zero significa que não formam grupos. Não se formam grupos em edifícios nem florestas. Mín.: 0 Máx.: 1000 Padrão: 20
        RallyGroupSize = 20,
        -- Percentagem em que os grupos de zombies podem variar em tamanho do padrão (tanto maior como mais pequenos).   Por exemplo, com variância de 50% com o tamanho padrão 20, os grupos vão variar entre 10 a 30 membros. Mín.: 0 Máx.: 100 Padrão: 50
        RallyGroupSizeVariance = 50,
        -- Distância percorrida por zombies reais para formar grupos se estiverem inativos. Mín.: 5 Máx.: 50 Padrão: 20
        RallyTravelDistance = 20,
        -- A distância entre grupos de zombies. Mín.: 5 Máx.: 25 Padrão: 15
        RallyGroupSeparation = 15,
        -- A proximidade dos membros de um grupo de zombies do seu \líder\. Mín.: 1 Máx.: 10 Padrão: 3
        RallyGroupRadius = 3,
        -- Controla o número máximo de zombies rastreados antes de iniciar a limpeza. 0 significa que os zombies não serão eliminados. Recomenda-se vivamente o valor predefinido (300). Aumentar este valor ou defini-lo como 0 pode causar graves problemas de desempenho. Para efeitos de resolução de problemas e comunicação de erros, por favor reproduz qualquer problema com a configuração predefinida antes de enviar um relatório. Mín.: 0 Máx.: 5000 Padrão: 300
        ZombiesCountBeforeDelete = 300,
    },
    MultiplierConfig = {
        -- O ritmo ao qual as habilidades sobem de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Global = 2.0,
        -- Quando está ativado, todas as habilidades vão utilizar o Multiplicador Global.
        GlobalToggle = true,
        -- O ritmo ao qual a habilidade de Condição Física sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Fitness = 1.0,
        -- O ritmo ao qual a habilidade de Força sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Strength = 1.0,
        -- O ritmo ao qual a habilidade de Correr Rápido sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Sprinting = 1.0,
        -- O ritmo ao qual a habilidade de Ligeireza sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Lightfoot = 1.0,
        -- O ritmo ao qual a habilidade de Destreza sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Nimble = 1.0,
        -- O ritmo ao qual a habilidade de Subtileza sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Sneak = 1.0,
        -- O ritmo ao qual a habilidade de Machado sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Axe = 1.0,
        -- O ritmo ao qual a habilidade de Contundentes Longas sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Blunt = 1.0,
        -- O ritmo ao qual a habilidade de Contundentes Curtas sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        SmallBlunt = 1.0,
        -- O ritmo ao qual a habilidade de Lâmina Longa sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        LongBlade = 1.0,
        -- O ritmo ao qual a habilidade de Lâmina Curta sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        SmallBlade = 1.0,
        -- O ritmo ao qual a habilidade de Lança sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Spear = 1.0,
        -- O ritmo ao qual a habilidade de Manutenção sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Maintenance = 1.0,
        -- O ritmo ao qual a habilidade de Carpintaria sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Woodwork = 1.0,
        -- O ritmo ao qual a habilidade de Culinária sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Cooking = 1.0,
        -- O ritmo ao qual a habilidade de Agricultura sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Farming = 1.0,
        -- O ritmo ao qual a habilidade de Primeiros Socorros sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Doctor = 1.0,
        -- O ritmo ao qual a habilidade de Eletricidade sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Electricity = 1.0,
        -- O ritmo ao qual a habilidade de Solda sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        MetalWelding = 1.0,
        -- O ritmo ao qual a habilidade de Mecânica sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Mechanics = 1.0,
        -- O ritmo ao qual a habilidade de Alfaiataria sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Tailoring = 1.0,
        -- O ritmo ao qual a habilidade de Mira sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Aiming = 1.0,
        -- O ritmo ao qual a habilidade de Recarga sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Reloading = 1.0,
        -- O ritmo ao qual a habilidade de Pesca sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Fishing = 1.0,
        -- O ritmo ao qual a habilidade de Armadilhagem sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Trapping = 1.0,
        -- O ritmo ao qual a habilidade de Forrageio sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        PlantScavenging = 1.0,
        -- O ritmo ao qual a habilidade de Lapidação sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        FlintKnapping = 1.0,
        -- O ritmo ao qual a habilidade de Alvenaria sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Masonry = 1.0,
        -- O ritmo ao qual a habilidade de Olaria sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Pottery = 1.0,
        -- O ritmo ao qual a habilidade de Entalhe sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Carving = 1.0,
        -- O ritmo ao qual a habilidade de Cuidado Animal sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Husbandry = 1.0,
        -- O ritmo ao qual a habilidade de Rastreamento sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Tracking = 1.0,
        -- O ritmo ao qual a habilidade de Metalurgia sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Blacksmith = 1.0,
        -- O ritmo ao qual a habilidade de Esquartejamento sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Butchering = 1.0,
        -- O ritmo ao qual a habilidade de Fabricação de Vidro sobe de nível. Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Glassmaking = 1.0,
        -- Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Side_L = 1.0,
        -- Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Side_R = 1.0,
        -- Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        ProstFamiliarity = 1.0,
        -- Mín.: 0.00 Máx.: 1000.00 Padrão: 1.00
        Lockpicking = 1.0,
    },
    JordanalSpawns = {
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.04
        UmbrellaCorp_UnitChance = 0.04,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.04
        THORNUnitChance = 0.04,
    },
    MarzGuns = {
        VanillaWeaponReplacement = true,
        VanillaAmmoReplacement = true,
        VanillaAttachmentReplacement = true,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 1.00
        LootMultiplier = 1.0,
        SpawnHighCapMags = true,
        SpawnExplosives = true,
        AutoRequipt = false,
    },
    DIYWeapons = {
        WeaponParts = true,
        -- Mín.: 0 Máx.: 1000 Padrão: 100
        ClassicLoot = 100,
        -- Mín.: 0 Máx.: 95 Padrão: 70
        ClassicNoise = 70,
        -- Mín.: 0 Máx.: 90 Padrão: 10
        ClassicRange = 10,
        -- Mín.: 1 Máx.: 5000 Padrão: 512
        ClassicDurability = 512,
        -- Mín.: 0 Máx.: 95 Padrão: 50
        WorkshopNoise = 50,
        -- Mín.: 0 Máx.: 90 Padrão: 20
        WorkshopRange = 20,
        -- Mín.: 1 Máx.: 5000 Padrão: 128
        WorkshopDurability = 128,
        -- Mín.: 0 Máx.: 95 Padrão: 30
        BottleNoise = 30,
        -- Mín.: 0 Máx.: 90 Padrão: 30
        BottleRange = 30,
        -- Mín.: 1 Máx.: 5000 Padrão: 32
        BottleDurability = 32,
        Weapons = true,
        Tools = true,
        Armor = true,
        -- Mín.: 10 Máx.: 1440 Padrão: 360
        TorchBurnTime = 360,
        -- Mín.: 0 Máx.: 100 Padrão: 20
        TorchIgnite = 20,
    },
    ISIL = {
        ExtendedMode = false,
        EnableDurability = true,
        CaliberBasedWear = true,
        -- Mín.: 0 Máx.: 100 Padrão: 60
        ProfessionalNoiseReduction = 60,
        -- Mín.: 0 Máx.: 100 Padrão: 40
        MetalPipeNoiseReduction = 40,
        -- Mín.: 1 Máx.: 10000 Padrão: 500
        ProfessionalDurability = 500,
        -- Mín.: 1 Máx.: 10000 Padrão: 100
        MetalPipeDurability = 100,
        ExtendedMode = false,
        EnableDurability = true,
        CaliberBasedWear = true,
        -- Mín.: 0 Máx.: 100 Padrão: 60
        ProfessionalNoiseReduction = 60,
        -- Mín.: 0 Máx.: 100 Padrão: 40
        MetalPipeNoiseReduction = 40,
        -- Mín.: 0 Máx.: 100 Padrão: 30
        HandTorchNoiseReduction = 30,
        -- Mín.: 0 Máx.: 100 Padrão: 20
        WaterBottleNoiseReduction = 20,
        -- Mín.: 1 Máx.: 10000 Padrão: 500
        ProfessionalDurability = 500,
        -- Mín.: 1 Máx.: 10000 Padrão: 100
        MetalPipeDurability = 100,
        -- Mín.: 1 Máx.: 10000 Padrão: 20
        HandTorchDurability = 20,
        -- Mín.: 1 Máx.: 10000 Padrão: 5
        WaterBottleDurability = 5,
    },
    DGVQHands = {
        SearchMode = 1,
        -- Mín.: 0.25 Máx.: 4.00 Padrão: 1.00
        SearchTime = 1.0,
        SearchValue = true,
        SearchNoise = true,
        SearchFast = true,
        SearchDarkness = true,
        SearchXP = true,
        PeerRule = 1,
        PeerHandsUp = true,
    },
    LBO = {
        -- Mín.: 15.00 Máx.: 49.00 Padrão: 49.00
        BagCapacity = 49.0,
        -- Mín.: 0.90 Máx.: 0.99 Padrão: 0.99
        BagRunSpeedModifier = 0.99,
        -- Mín.: 50.00 Máx.: 99.00 Padrão: 99.00
        BagWeightReduction = 99.0,
        -- Mín.: 0 Máx.: 10 Padrão: 5
        BackpackCommon = 5,
        -- Mín.: 0 Máx.: 10 Padrão: 5
        BackpackRare = 5,
        -- Mín.: 0 Máx.: 10 Padrão: 5
        BackpackZombies = 5,
        -- Mín.: 0 Máx.: 10 Padrão: 5
        Magazine = 5,
        StartWithLBGrey = false,
    },
    ViewpointThrowables = {
        Enabled = true,
        -- Mín.: 0.25 Máx.: 3.00 Padrão: 1.00
        StrengthMultiplier = 1.0,
        -- Mín.: 0.50 Máx.: 20.00 Padrão: 5.00
        MinThrowSpeed = 5.0,
        -- Mín.: 2.00 Máx.: 40.00 Padrão: 16.00
        MaxThrowSpeed = 16.0,
        -- Mín.: 0.10 Máx.: 6.00 Padrão: 1.10
        ChargeTime = 1.1,
        EnableUnderhand = true,
        EnableRolling = true,
        -- Mín.: 0.00 Máx.: 1.50 Padrão: 0.60
        MomentumInfluence = 0.6,
        ImpactDamage = true,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        ImpactDamageMultiplier = 1.0,
        PlayerImpactDamage = false,
        ZombieDistraction = true,
        -- Mín.: 0.00 Máx.: 4.00 Padrão: 1.00
        DistractionMultiplier = 1.0,
        ObjectThrowing = true,
        -- Mín.: 0.10 Máx.: 10.00 Padrão: 3.00
        MaxObjectWeight = 3.0,
        -- Mín.: 0.00 Máx.: 2.00 Padrão: 1.00
        GrenadeBounceMultiplier = 1.0,
        -- Mín.: 0.00 Máx.: 2.00 Padrão: 1.00
        ObjectBounceMultiplier = 1.0,
        WindowBreaking = true,
        ServerValidation = true,
        MaxPreview = 3,
        AllowCooking = true,
        -- Mín.: 1 Máx.: 50 Padrão: 6
        MaxActivePerPlayer = 6,
        -- Mín.: 0.00 Máx.: 3.00 Padrão: 0.35
        ThrowCooldown = 0.35,
        -- Mín.: 0.20 Máx.: 3.00 Padrão: 1.00
        GravityMultiplier = 1.0,
        DebugLogging = false,
        AllowDebugDraw = false,
        FlashbangBlinds = true,
        -- Mín.: 4.00 Máx.: 40.00 Padrão: 16.00
        FlashbangRange = 16.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        FireDamageMultiplier = 1.0,
        -- Mín.: 10.00 Máx.: 90.00 Padrão: 32.00
        LauncherSpeed = 32.0,
    },
    TOC = {
        -- Mín.: 1 Máx.: 10 Padrão: 1
        CicatrizationSpeed = 1,
        -- Mín.: 0 Máx.: 5 Padrão: 1
        WoundDirtynessMultiplier = 1,
        -- Mín.: 1 Máx.: 3 Padrão: 2
        SurgeonAbilityImportance = 2,
        EnableZombieAmputations = false,
        -- Mín.: 0 Máx.: 10 Padrão: 1
        ZombieAmputationDamageThreshold = 1,
        -- Mín.: 0 Máx.: 100 Padrão: 25
        ZombieAmputationDamageChance = 25,
        -- Mín.: 1 Máx.: 90 Padrão: 20
        CureWindow = 20,
        -- Mín.: 0 Máx.: 99 Padrão: 40
        LateGambleWindow = 40,
        ShowSymptoms = true,
        -- Mín.: 0 Máx.: 10 Padrão: 2
        DiagnosisMinDoctor = 2,
        RevealOutcome = false,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        SurgeryRiskMultiplier = 1.0,
        -- Mín.: 0 Máx.: 80 Padrão: 25
        ScreamRadius = 25,
        -- Mín.: 0 Máx.: 50 Padrão: 30
        SleepingPillAnesthesia = 30,
        -- Mín.: 0 Máx.: 300 Padrão: 100
        CrutchStaminaDrain = 100,
        -- Mín.: 0 Máx.: 300 Padrão: 100
        CrawlStaminaDrain = 100,
        -- Mín.: 0 Máx.: 100 Padrão: 50
        AmputeeTraitStaminaDrain = 50,
        HideAmputeeTraits = false,
        SelfAmputationHigh = false,
        DropSeveredLimbs = true,
        EnableLegAmputations = true,
        SepsisEnabled = true,
        -- Mín.: 1 Máx.: 5 Padrão: 2
        SepsisSpeed = 2,
        -- Mín.: 0 Máx.: 14 Padrão: 5
        ConvalescenceDays = 5,
        PhantomPain = true,
        CarryPenalty = true,
        ProsthesisWear = true,
        -- Mín.: 0.10 Máx.: 5.00 Padrão: 1.00
        ProsthesisWearMultiplier = 1.0,
        ZombieCrawlerOnLegHit = true,
    },
    NepSlowDiscomfort = {
        -- Mín.: 0.00 Máx.: 10.00 Padrão: 0.10
        RateChangeUp = 0.1,
        -- Mín.: 0.00 Máx.: 10.00 Padrão: 1.00
        RateChangeDown = 1.0,
        -- Mín.: 1 Máx.: 1000 Padrão: 30
        TicksBetweenChecks = 30,
        DebugMode = false,
    },
    ProjectWriting = {
        Freehand = true,
        -- Mín.: 0 Máx.: 6000 Padrão: 0
        PageCharLimit = 0,
        VanillaMap = false,
    },
    KillCount = {
        doExport = false,
        includePostDeathUI = true,
        -- Mín.: 0 Máx.: 10000000 Padrão: 500
        MaxUpdateDelay = 500,
        shareOnServer = true,
        keepTrackOfDead = true,
    },
    DAMN = {
        AlLAV300Spawns = true,
        AllowBushmasterSpawns = true,
    },
    SMB_steps = {
        LadderMode = 1,
        Effort = true,
        Falls = 1,
    },
    NnC = {
        Narcotics = 2,
        NarcoticsCar = 2,
        NarcoticsZombie = 2,
        SpawnBenzos = true,
        SpawnOpioids = true,
        SpawnPsychedelics = true,
        SpawnWeed = true,
        SpawnStimulants = true,
        SpawnSteroids = true,
        PlayerDrugSpawn = true,
        ScreenEffects = true,
        DevPrint = 1,
    },
    AmmoLootDropGunsOfMarzB42 = {
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 1.80
        DropRate = 1.8,
        -- Mín.: 1 Máx.: 99 Padrão: 10
        LooseRoundsMax = 10,
        ArmedZombiesOnly = false,
        Ammo9x19_Bullet = true,
        Ammo45_Bullet = true,
        Ammo38_Bullet = true,
        Ammo357_Bullet = true,
        Ammo44_Bullet = true,
        Ammo50_Bullet = true,
        Ammo223_Bullet = true,
        Ammo556x45_Bullet = true,
        Ammo556x45_Bullet_HollowPoint = true,
        Ammo556x45_Bullet_ArmorPiercing = true,
        Ammo556x45_Bullet_Subsonic = true,
        Ammo556x45_Bullet_Overpressured = true,
        Ammo308_Bullet = true,
        Ammo762x51_Bullet = true,
        Ammo762x54_Bullet = true,
        Ammo762x39_Bullet = true,
        Ammo545x39_Bullet = true,
        Ammo9x39_Bullet = true,
        Ammo3006_Bullet = true,
        Ammo3030_Bullet = true,
        Ammo4570_Bullet = true,
        Ammo12Gauge_Shell_Buckshot = true,
        Ammo12Gauge_Shell_Slug = true,
        Ammo40mm_Round_Buckshot = true,
        Ammo40mm_Round_HE = true,
        Ammo40mm_Round_Incendiary = true,
        AmmoBullets9mm = true,
        AmmoBullets45 = true,
        AmmoBullets44 = true,
        AmmoBullets38 = true,
        AmmoBullets357 = true,
        AmmoShotgunShells = true,
        Ammo3030Bullets = true,
        Ammo308Bullets = true,
        Ammo556Bullets = true,
    },
    AmmoLootDropGunsOfMarzB42Box = {
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.18
        DropRate = 0.18,
        ArmedZombiesOnly = false,
        Ammo9x19_Box = true,
        Ammo45_Box = true,
        Ammo38_Box = true,
        Ammo357_Box = true,
        Ammo44_Box = true,
        Ammo50_Box = true,
        Ammo223_Box = true,
        Ammo556x45_Box = true,
        Ammo556x45_Box_HollowPoint = true,
        Ammo556x45_Box_ArmorPiercing = true,
        Ammo556x45_Box_Subsonic = true,
        Ammo556x45_Box_Overpressured = true,
        Ammo308_Box = true,
        Ammo762x51_Box = true,
        Ammo762x54_Box = true,
        Ammo762x39_Box = true,
        Ammo545x39_Box = true,
        Ammo9x39_Box = true,
        Ammo3006_Box = true,
        Ammo3030_Box = true,
        Ammo4570_Box = true,
        Ammo12Gauge_Box_Buckshot = true,
        Ammo12Gauge_Box_Slug = true,
        Ammo40mm_Box_Buckshot = true,
        Ammo40mm_Box_HE = true,
        Ammo40mm_Box_Incendiary = true,
        AmmoBullets9mmBox = true,
        AmmoBullets45Box = true,
        AmmoBullets44Box = true,
        AmmoBullets38Box = true,
        AmmoBullets357Box = true,
        AmmoShotgunShellsBox = true,
        Ammo3030Box = true,
        Ammo308Box = true,
        Ammo556Box = true,
    },
    AmmoLootDropGunsOfMarzB42Carton = {
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.02
        DropRate = 0.018,
        ArmedZombiesOnly = false,
        Ammo9x19_Carton = true,
        Ammo45_Carton = true,
        Ammo38_Carton = true,
        Ammo357_Carton = true,
        Ammo44_Carton = true,
        Ammo50_Carton = true,
        Ammo223_Carton = true,
        Ammo556x45_Carton = true,
        Ammo556x45_Carton_HollowPoint = true,
        Ammo556x45_Carton_ArmorPiercing = true,
        Ammo556x45_Carton_Subsonic = true,
        Ammo556x45_Carton_Overpressured = true,
        Ammo308_Carton = true,
        Ammo762x51_Carton = true,
        Ammo762x54_Carton = true,
        Ammo762x39_Carton = true,
        Ammo545x39_Carton = true,
        Ammo9x39_Carton = true,
        Ammo3006_Carton = true,
        Ammo3030_Carton = true,
        Ammo4570_Carton = true,
        Ammo12Gauge_Carton_Buckshot = true,
        Ammo12Gauge_Carton_Slug = true,
        AmmoBullets9mmCarton = true,
        AmmoBullets45Carton = true,
        AmmoBullets44Carton = true,
        AmmoBullets38Carton = true,
        AmmoBullets357Carton = true,
        AmmoShotgunShellsCarton = true,
        Ammo3030Carton = true,
        Ammo308Carton = true,
        Ammo556Carton = true,
    },
    AmmoLootDropGunsOfMarzB42Crate = {
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.01
        DropRate = 0.005,
        ArmedZombiesOnly = false,
        Ammo9x19_Crate = true,
        Ammo45_Crate = true,
        Ammo38_Crate = true,
        Ammo357_Crate = true,
        Ammo44_Crate = true,
        Ammo50_Crate = true,
        Ammo223_Crate = true,
        Ammo556x45_Crate = true,
        Ammo556x45_Crate_HollowPoint = true,
        Ammo556x45_Crate_ArmorPiercing = true,
        Ammo556x45_Crate_Subsonic = true,
        Ammo556x45_Crate_Overpressured = true,
        Ammo308_Crate = true,
        Ammo762x51_Crate = true,
        Ammo762x54_Crate = true,
        Ammo762x39_Crate = true,
        Ammo545x39_Crate = true,
        Ammo9x39_Crate = true,
        Ammo3006_Crate = true,
        Ammo3030_Crate = true,
        Ammo4570_Crate = true,
        Ammo12Gauge_Crate_Buckshot = true,
        Ammo12Gauge_Crate_Slug = true,
    },
    AmmoLootDropGunsOfMarzB42Magazine = {
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.50
        DropRate = 0.5,
        ArmedZombiesOnly = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 50.00
        MagazineLoaded = 50.0,
        Mags556x45_Bullet = true,
        Mags12Gauge_Shell_Buckshot = true,
        Mags9x19_Bullet = true,
        Mags762x51_Bullet = true,
        Mags45_Bullet = true,
        Mags223_Bullet = true,
        Mags3006_Bullet = true,
        Mags545x39_Bullet = true,
        Mags762x39_Bullet = true,
        Mags762x54_Bullet = true,
        Mags50_Bullet = true,
        Mags9x39_Bullet = true,
        MagsBullets9mm = true,
        MagsBullets45 = true,
        MagsBullets44 = true,
        Mags308Bullets = true,
        Mags556Bullets = true,
    },
    AmmoLootDropGunsOfMarzB42Weapon = {
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.10
        DropRate = 0.1,
        ArmedZombiesOnly = false,
        DropMagazine = true,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 50.00
        MagazineLoaded = 50.0,
        Guns556x45_Bullet = true,
        Guns12Gauge_Shell_Buckshot = true,
        Guns9x19_Bullet = true,
        Guns762x51_Bullet = true,
        Guns45_Bullet = true,
        Guns357_Bullet = true,
        Guns3006_Bullet = true,
        Guns38_Bullet = true,
        Guns40mm = true,
        Guns545x39_Bullet = true,
        Guns762x39_Bullet = true,
        Guns762x54_Bullet = true,
        Guns223_Bullet = true,
        Guns3030_Bullet = true,
        Guns308_Bullet = true,
        Guns44_Bullet = true,
        Guns4570_Bullet = true,
        Guns50_Bullet = true,
        Guns9x39_Bullet = true,
        GunsBullets9mm = true,
        GunsBullets45 = true,
        GunsBullets44 = true,
        GunsBullets38 = true,
        GunsShotgunShells = true,
        Guns3030Bullets = true,
        GunsBullets357 = true,
        Guns308Bullets = true,
        Guns556Bullets = true,
    },
    BCGRareWeapons = {
        -- Mín.: 0 Máx.: 3650 Padrão: 0
        VikingAxeMinDays = 0,
        -- Mín.: 0 Máx.: 3650 Padrão: 0
        ReinforcedBaseballBatMinDays = 0,
        -- Mín.: 0 Máx.: 3650 Padrão: 0
        KatanaMinDays = 0,
    },
    TakeABathAndShower = {
        GeneralSection = false,
        WaterTemperatureConcept = true,
        -- Mín.: 0 Máx.: 1000 Padrão: 100
        RemainTubFaucetWater = 100,
        -- Mín.: 0 Máx.: 1000 Padrão: 20
        RemainShowerFaucetWater = 20,
        RemainingWaterRandomizationIntensity = 1,
        BathItemSpawnChance = 3,
        BathSaltSpawnChance = 2,
        TubFluidContainerSection = false,
        -- Mín.: 100 Máx.: 1000 Padrão: 200
        TubWaterCapacity = 200,
        TubRainCollect = true,
        TubWaterGetDirty = true,
        EnableReheat = true,
        AvailableAllFluid = false,
        BathAndShowerSection = false,
        -- Mín.: 0.00 Máx.: 1.00 Padrão: 0.80
        WashInBathConsumeWater = 0.8,
        -- Mín.: 0 Máx.: 200 Padrão: 80
        ShowerConsumeWater = 80,
        -- Mín.: 0 Máx.: 240 Padrão: 30
        BathingBenefitDailyMinutes = 30,
        DisableNegativeEffectsOfBathing = false,
        DisableFeelingStressByGaze = false,
        BodyGrimeSection = false,
        EnableBodyGrime = true,
        WashSelfRemovesGrime = true,
        EnableGrimeWash = true,
        GrimeWashRequiresSoap = false,
        EnableBodyGrimeMoodle = true,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.80
        BodyGrimeIncreasedBase = 0.8,
        -- Mín.: 0 Máx.: 100 Padrão: 30
        BloodToGrimeThreshold = 30,
        -- Mín.: 0 Máx.: 100 Padrão: 30
        DirtToGrimeThreshold = 30,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 1.00
        BloodAndDirtMultiplier = 1.0,
        GrimeDiscomfort = true,
        -- Mín.: 0.00 Máx.: 1.00 Padrão: 0.15
        GrimeDiscomfort1 = 0.15,
        -- Mín.: 0.00 Máx.: 1.00 Padrão: 0.30
        GrimeDiscomfort2 = 0.3,
        -- Mín.: 0.00 Máx.: 1.00 Padrão: 0.55
        GrimeDiscomfort3 = 0.55,
        GrimeNoxiousSmell = true,
    },
    KATTAJ1 = {
        Category1 = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 1.00
        BlackGearedZombiesPatriotArmy = 1.0,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.80
        BlackGearedZombiesDefenderArmy = 0.8,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.40
        BlackGearedZombiesVanguardArmy = 0.4,
        EmptyLine11 = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 2.00
        DesertGearedZombiesPatriotArmy = 2.0,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 1.00
        DesertGearedZombiesDefenderArmy = 1.0,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.50
        DesertGearedZombiesVanguardArmy = 0.5,
        EmptyLine12 = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 4.00
        GreenGearedZombiesPatriotArmy = 4.0,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 2.00
        GreenGearedZombiesDefenderArmy = 2.0,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 1.00
        GreenGearedZombiesVanguardArmy = 1.0,
        EmptyLine13 = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 1.00
        WhiteGearedZombiesPatriotArmy = 1.0,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.80
        WhiteGearedZombiesDefenderArmy = 0.8,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.40
        WhiteGearedZombiesVanguardArmy = 0.4,
        EmptyLine9 = false,
        Category9 = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.08
        BlackGearedZombiesPatriotDefault = 0.08,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.06
        BlackGearedZombiesDefenderDefault = 0.06,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.04
        BlackGearedZombiesVanguardDefault = 0.04,
        EmptyLine14 = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.20
        DesertGearedZombiesPatriotDefault = 0.2,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.10
        DesertGearedZombiesDefenderDefault = 0.1,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.05
        DesertGearedZombiesVanguardDefault = 0.05,
        EmptyLine15 = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.10
        GreenGearedZombiesPatriotDefault = 0.1,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.08
        GreenGearedZombiesDefenderDefault = 0.08,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.06
        GreenGearedZombiesVanguardDefault = 0.06,
        EmptyLine16 = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.06
        WhiteGearedZombiesPatriotDefault = 0.06,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.05
        WhiteGearedZombiesDefenderDefault = 0.05,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.04
        WhiteGearedZombiesVanguardDefault = 0.04,
        EmptyLine10 = false,
        Category10 = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 3.00
        BlackGearedZombiesPatriotSecretBase = 3.0,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 4.00
        BlackGearedZombiesDefenderSecretBase = 4.0,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 2.00
        BlackGearedZombiesVanguardSecretBase = 2.0,
        EmptyLine17 = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.20
        DesertGearedZombiesPatriotSecretBase = 0.2,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.40
        DesertGearedZombiesDefenderSecretBase = 0.4,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.60
        DesertGearedZombiesVanguardSecretBase = 0.6,
        EmptyLine18 = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.60
        GreenGearedZombiesPatriotSecretBase = 0.6,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.80
        GreenGearedZombiesDefenderSecretBase = 0.8,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 1.00
        GreenGearedZombiesVanguardSecretBase = 1.0,
        EmptyLine19 = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.80
        WhiteGearedZombiesPatriotSecretBase = 0.8,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 1.00
        WhiteGearedZombiesDefenderSecretBase = 1.0,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 2.00
        WhiteGearedZombiesVanguardSecretBase = 2.0,
        EmptyLine2 = false,
        Category2 = false,
        EnableBlackGearLoot = true,
        EnableDesertGearLoot = true,
        EnableGreenGearLoot = true,
        EnableWhiteGearLoot = true,
        EnablePressGearLoot = true,
        EmptyLine3 = false,
        Category3 = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.03
        PatriotGear = 0.03,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.02
        DefenderGear = 0.015,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.01
        VanguardGear = 0.005,
        EmptyLine4 = false,
        Category4 = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.05
        PocketBackpack = 0.05,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.03
        StrategistBackpack = 0.025,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.01
        RangerBackpack = 0.0125,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.00
        ColossusBackpack = 2.5E-4,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.01
        EchoBackpack = 0.0125,
        EmptyLine5 = false,
        Category5 = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.03
        StormPackSmall = 0.03,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.02
        StormPackMedium = 0.015,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.01
        StormPackLarge = 0.005,
        EmptyLine6 = false,
        Category6 = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.03
        PouchesSmall = 0.03,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.02
        PouchesMedium = 0.015,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.01
        PouchesLarge = 0.005,
        EmptyLine7 = false,
        Category7 = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.03
        HipBagSmall = 0.03,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.02
        HipBagMedium = 0.015,
        EmptyLine8 = false,
        Category8 = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.04
        HolsterSheath = 0.04,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.04
        HeadApparel = 0.04,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.02
        Balaclava = 0.02,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.04
        Jacket = 0.04,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.04
        Gloves = 0.04,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.02
        MilitaryTShirts = 0.02,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.02
        PantsShorts = 0.02,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.04
        BootsShoes = 0.04,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.04
        ThermalUnderwear = 0.04,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.01
        NonMilitary = 0.01,
    },
    ButtstrokeOption = {
        -- Mín.: 0.00 Máx.: 200.00 Padrão: 5.00
        Damage = 5.0,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.01
        EnduranceLost = 0.005,
        -- Mín.: 0 Máx.: 100 Padrão: 1
        WeaponConditionLost = 1,
    },
    SPNCharCustom = {
        AllowCustomisationChange = 4,
        AdminLockedCustomisation = "",
        -- Mín.: 0 Máx.: 20 Padrão: 10
        BodyHairGrowth = 10,
        -- Mín.: 0 Máx.: 20 Padrão: 6
        StubbleHeadGrowth = 6,
        -- Mín.: 0 Máx.: 20 Padrão: 3
        StubbleBeardGrowth = 3,
        BodyHairGrowthEnabled = 1,
        MuscleVisuals = 1,
        -- Mín.: 0.10 Máx.: 1.00 Padrão: 0.50
        MissingEyeVisionModifier = 0.5,
        WashMakeup = true,
    },
    TakeABath = {
        Headwear = true,
        Clothes = true,
        Underwear = true,
        Backpack = true,
        consume_water = 1,
    },
    TrancasRemoviveis = {
        WorldArt = true,
        -- Mín.: 0 Máx.: 10 Padrão: 2
        CarpentryLevel = 2,
        -- Mín.: 0 Máx.: 10 Padrão: 4
        WeldingLevel = 4,
        -- Mín.: 1 Máx.: 30 Padrão: 2
        OperateSeconds = 2,
        -- Mín.: 5 Máx.: 600 Padrão: 30
        BuildSeconds = 30,
        MetalEnabled = true,
        SpikesEnabled = true,
        -- Mín.: 0 Máx.: 10 Padrão: 6
        SpikeCarpentry = 6,
        -- Mín.: 0 Máx.: 10 Padrão: 7
        SpikeCarpentryX = 7,
        -- Mín.: 500 Máx.: 20000 Padrão: 2500
        SpikeHealth = 2500,
        -- Mín.: 500 Máx.: 20000 Padrão: 4000
        SpikeMetalHealth = 4000,
        -- Mín.: 0 Máx.: 1000 Padrão: 15
        SpikeDamage = 15,
        -- Mín.: 1 Máx.: 100000 Padrão: 300
        SpikeHits = 300,
        SpikesInside = false,
        BarsOutside = false,
    },
    CHStatusHUD = {
        RestrictStats = false,
        AllowVerifyTool = false,
        AllowHealth = true,
        AllowFood = true,
        AllowWater = true,
        AllowRest = true,
        AllowEndurance = true,
        AllowFitness = true,
        AllowStress = true,
        AllowPanic = true,
        AllowPain = true,
        AllowUnhappy = true,
        AllowBoredom = true,
        AllowBodyTemp = true,
        AllowAnger = true,
        AllowMorale = true,
        AllowNicotine = true,
        AllowIdleness = true,
        AllowSanity = true,
        AllowHeatGen = true,
        AllowWetness = true,
        AllowDiscomfort = true,
        AllowFoodSickness = true,
        AllowPoison = true,
        AllowSickness = true,
        AllowInfection = true,
        AllowFever = true,
        AllowDrunk = true,
        AllowCarry = true,
        AllowBodyWeight = true,
        AllowCalories = true,
        AllowProteins = true,
        AllowCarbs = true,
        AllowLipids = true,
        AllowThresholdTicks = true,
    },
    ZHB = {
        -- Mín.: 1.00 Máx.: 50.00 Padrão: 30.00
        NoSkullBagCapacity = 30.0,
        -- Mín.: 0.00 Máx.: 99.00 Padrão: 85.00
        NoSkullBagWeightReduction = 85.0,
        -- Mín.: 1.00 Máx.: 50.00 Padrão: 34.00
        SkullBagCapacity = 34.0,
        -- Mín.: 0.00 Máx.: 99.00 Padrão: 87.00
        SkullBagWeightReduction = 87.0,
        -- Mín.: 0.10 Máx.: 10.00 Padrão: 2.00
        BagWeight = 2.0,
        -- Mín.: 0.50 Máx.: 1.00 Padrão: 0.95
        BagRunSpeedModifier = 0.95,
    },
    CommonSense = {
        ObviousCollecting = true,
        DisableLoot = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 1.00
        LootMultiplier = 1.0,
        PryingLoosesCondition = true,
        -- Mín.: 0.00 Máx.: 1.00 Padrão: 0.80
        PryingChanceMultiplier = 0.8,
        -- Mín.: 0 Máx.: 100 Padrão: 100
        BuildingWindowShatterChance = 100,
        PrySafeDoors = false,
        -- Mín.: 0 Máx.: 10 Padrão: 8
        ReinforcedDoorLevel = 8,
        PryVehicleDoors = true,
        BreakVehicleLock = true,
        -- Mín.: 0 Máx.: 100 Padrão: 20
        CarWindowShatterChance = 20,
        GunStats = true,
        ReloadAllMags = true,
        ReplaceBandage = true,
        WashOnly = true,
        -- Mín.: 0 Máx.: 100 Padrão: 33
        CanWoundChance = 33,
    },
    ProximityInventory = {
        ZombieOnly = false,
    },
    HB = {
        PermanentCasings = true,
        CustomIcons = true,
        CasingSounds = true,
        BanditsCasings = false,
        ManualRacking = false,
    },
    SmartRadialMenu = {
        EnableRipAllClothing = false,
        EnableWringOutAllClothes = false,
        EnableReloadUnloadAllMagazines = false,
        EnableStopAllRingingAlarms = false,
    },
    FancyHandwork = {
        -- Mín.: 0 Máx.: 11 Padrão: 3
        ExperiencedAim = 3,
        -- Mín.: 0.01 Máx.: 60.00 Padrão: 1.00
        TurnDelaySec = 1.0,
        DisableTurn = 2,
        TurnBehavior = 2,
        HideDoorProgressBar = false,
        HideVehicleWalkProgressBar = false,
        EnableLeftHandAiming = true,
    },
    BrutalHandwork = {
        DualWieldMelee = false,
        EnableUnarmed = true,
        AlwaysUnarmed = false,
    },
    CompanionDogs = {
        -- Mín.: 1 Máx.: 1000 Padrão: 100
        TameThreshold = 100,
        -- Mín.: 0 Máx.: 30 Padrão: 0
        MaxCompanions = 0,
        CombatEnabled = true,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        DogDamageMultiplier = 1.0,
        UpkeepEnabled = true,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        NeedsRateMultiplier = 1.0,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 12.00
        LoyaltyDecayPerDay = 12.0,
        ProteinNeedEnabled = true,
        -- Mín.: 6 Máx.: 168 Padrão: 72
        ProteinHours = 72,
        SentinelEnabled = true,
        BondingEnabled = true,
        RestedBuffEnabled = true,
        -- Mín.: 0.50 Máx.: 24.00 Padrão: 2.00
        RestedBuffHours = 2.0,
        BreedMoodlesEnabled = true,
        -- Mín.: 0.10 Máx.: 10.00 Padrão: 0.50
        SkillXPRate = 0.5,
        FarmCareEnabled = true,
        TricksEnabled = true,
        DogNoiseAttractsZombies = true,
        ShowNameTags = true,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        DogSpawnMultiplier = 1.0,
        WildDogsInvincible = false,
        HostileAnimals = true,
        -- Mín.: 0 Máx.: 100 Padrão: 10
        HostileDownedChance = 10,
        -- Mín.: 1 Máx.: 72 Padrão: 6
        HostileBleedOutHours = 6,
        -- Mín.: 1 Máx.: 168 Padrão: 12
        HostileRecoveryHours = 12,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        HostileDamageMultiplier = 1.0,
        -- Mín.: 0.10 Máx.: 10.00 Padrão: 1.00
        HostileToughnessMultiplier = 1.0,
        -- Mín.: 0.00 Máx.: 10.00 Padrão: 1.00
        WolfPackMultiplier = 1.0,
        -- Mín.: 0 Máx.: 365 Padrão: 30
        WolfRepopulateDays = 30,
        DespawnOnOwnerOffline = true,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        CargoCapacityMultiplier = 1.0,
        BreedingEnabled = true,
        -- Mín.: 1 Máx.: 60 Padrão: 4
        GestationDays = 4,
        -- Mín.: 1 Máx.: 365 Padrão: 90
        MaturityDays = 90,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 5.00
        BreedChancePerDay = 5.0,
        TripOverDogs = true,
        VetCareEnabled = true,
        VetRecipesUnlocked = true,
        Death = false,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.40
        VetWoundChance = 0.4,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.50
        VetSprainChance = 0.5,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 10.00
        VetWormsChance = 10.0,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 25.00
        VetSpoiledChance = 25.0,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 15.00
        VetFluChance = 15.0,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 1.50
        VetHeartwormChance = 1.5,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 5.00
        VetAllergyChance = 5.0,
        -- Mín.: 0.00 Máx.: 100.00 Padrão: 0.20
        VetInfestChance = 0.2,
    },
    SBFPlus = {
        DebugLogging = false,
    },
    NeatLockpicking = {
        EnableHotwire = true,
        EnableWindowLockpick = false,
        -- Mín.: 3 Máx.: 10 Padrão: 6
        PinCount = 6,
        -- Mín.: 0 Máx.: 100 Padrão: 50
        BreakChanceAtZeroSkill = 50,
        -- Mín.: 0 Máx.: 100 Padrão: 5
        BreakChanceMinimum = 5,
        NoiseOnFail = true,
        ResetPinsOnBreak = true,
        -- Mín.: 0.10 Máx.: 5.00 Padrão: 1.00
        BrokenLockpickDuration = 1.0,
        -- Mín.: 1 Máx.: 10 Padrão: 4
        RandomPinCountMin = 4,
        -- Mín.: 1 Máx.: 10 Padrão: 7
        RandomPinCountMax = 7,
        -- Mín.: 3 Máx.: 10 Padrão: 8
        ReinforcedDoorPinCount = 8,
        -- Mín.: 90 Máx.: 900 Padrão: 180
        NormalDoorArrowSpeed = 180,
        -- Mín.: 180 Máx.: 1800 Padrão: 360
        ReinforcedDoorArrowSpeed = 360,
        ReinforcedReverseArrowOnHit = true,
        -- Mín.: 1 Máx.: 100 Padrão: 10
        ReinforcedYellowHitValue = 10,
        -- Mín.: 1 Máx.: 100 Padrão: 20
        ReinforcedGreenHitValue = 20,
        CrowbarProgressDecayEnabled = true,
        -- Mín.: 0.50 Máx.: 10.00 Padrão: 2.00
        CrowbarProgressDecayInterval = 2.0,
        -- Mín.: 1 Máx.: 10 Padrão: 1
        CrowbarProgressDecayAmount = 1,
        -- Mín.: 0.10 Máx.: 3.00 Padrão: 0.50
        CrowbarExhaustionMultiplier = 0.5,
        PinResistanceEnabled = false,
    },
    CyesPushDoors = {
        -- Mín.: 0.00 Máx.: 2.00 Padrão: 1.00
        ZombieDamageMultiplier = 1.0,
        -- Mín.: 0.25 Máx.: 2.00 Padrão: 1.00
        ZombiesAffectedMultiplier = 1.0,
        -- Mín.: 0.50 Máx.: 2.00 Padrão: 1.00
        DoorBlockCapacityMultiplier = 1.0,
        -- Mín.: 0 Máx.: 100 Padrão: 35
        ZombieKnockdownChance = 35,
        -- Mín.: 0.00 Máx.: 3.00 Padrão: 1.00
        DoorWearMultiplier = 1.0,
        -- Mín.: 0.00 Máx.: 3.00 Padrão: 1.00
        ForcedOpeningDoorWearMultiplier = 1.0,
        -- Mín.: 0.25 Máx.: 3.00 Padrão: 1.00
        GarageDoorWearMultiplier = 1.0,
        -- Mín.: 0.00 Máx.: 3.00 Padrão: 1.00
        GarageFailureChanceMultiplier = 1.0,
        -- Mín.: 0.00 Máx.: 3.00 Padrão: 1.00
        EnduranceCostMultiplier = 1.0,
        -- Mín.: 0.00 Máx.: 2.00 Padrão: 1.00
        ForcedOpeningFractureRiskMultiplier = 1.0,
        -- Mín.: 0.00 Máx.: 3.00 Padrão: 1.00
        ArmStrainGainMultiplier = 1.0,
        -- Mín.: 0.25 Máx.: 5.00 Padrão: 1.00
        ArmStrainUsageLimitMultiplier = 1.0,
        -- Mín.: 0.25 Máx.: 3.00 Padrão: 1.00
        GarageArmStrainMultiplier = 1.0,
        -- Mín.: 0.00 Máx.: 2.00 Padrão: 1.00
        ArmStrainPenaltyMultiplier = 1.0,
        -- Mín.: 0.25 Máx.: 3.00 Padrão: 1.00
        ArmStrainRecoveryMultiplier = 1.0,
        DamagePlayers = true,
        KnockDownPlayers = true,
        -- Mín.: 0 Máx.: 100 Padrão: 25
        PlayerKnockdownChance = 25,
        AffectCrawlers = true,
        AllowImpactsFromBothSides = false,
        HideIndividualOptions = false,
        GlobalImpactFeedback = true,
    },
    JSling = {
        EnableSlingLoot = true,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        SlingLootMultiplier = 1.0,
        EnableAccessoryLoot = true,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        AccessoryLootMultiplier = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_ArmyBunkerLockers = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_ArmyBunkerStorage = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_ArmyHangarOutfit = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_PoliceLockers = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_PoliceStorageGuns = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_PoliceStorageAmmunition = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_PoliceStorageArmor = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_PoliceOutfit = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_PoliceStateOutfit = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_PoliceStorageOutfit = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_Police_TruckBed = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_ArmyStorageGuns = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_ArmyStorageAmmunition = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_ArmyStorageOutfit = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_ArmySurplusBackpacks = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_ArmySurplusOutfit = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_ArmySurplusMisc = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_ArmySurplusTools = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_LockerArmyBedroom = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_LockerArmyBedroomHome = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_GunStoreDisplayCase = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_GunStoreShelf = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_GunStoreAccessories = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_GunStoreGuns = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_GunStoreRifles = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_GunStoreShotguns = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_GunStoreBodyArmor = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_HuntingLockers = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_RangerLockers = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_RangerStorageGuns = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_RangerOutfit = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_SurvivalGear = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_SurvivalistTruckBed = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_HunterTruckBed = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_FirearmWeapons = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_GarageFirearms = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_CampingStoreGear = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_CampingStoreBackpacks = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_CampingLockers = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_PawnShopGunsSpecial = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_PawnShopKnives = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_PlankStashGun = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_MeleeWeapons = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_WardrobeRedneck = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_DrugLabGuns = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_SurvivorCache1_SurvivorCrate = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_SurvivorCache2_SurvivorCrate = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_Bag_WeaponBag = 1.0,
        -- Mín.: 0.00 Máx.: 5.00 Padrão: 1.00
        LootSource_Bag_SurvivorBag = 1.0,
        EnableZombieSlings = true,
        -- Mín.: 0 Máx.: 100 Padrão: 4
        PoliceZombieSlingChance = 4,
        -- Mín.: 0 Máx.: 100 Padrão: 8
        MilitaryZombieSlingChance = 8,
        -- Mín.: 0 Máx.: 100 Padrão: 2
        MilitaryZombieFirearmChance = 2,
    },
}
