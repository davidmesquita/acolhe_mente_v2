# AcolheMEnte · Guia visual para outra IA

## Briefing

Recrie a interface da **AcolheMEnte**, uma plataforma brasileira de atendimento psicológico. O primeiro contato é o catálogo, não uma tela de login. A experiência deve ajudar a pessoa a conhecer profissionais, entender sua abordagem e escolher um horário sem pressão. A marca combina o calor de um consultório iluminado com a clareza de uma agenda.

**Escopo deste guia:** visual, componentes, textos, estados e navegação de demonstração. Use apenas personagens e consultas fictícias. Não implemente autenticação, banco de dados, permissões, videochamada, gravação ou transcrição real a partir deste documento. Se o destino for um projeto Ruby on Rails, use o layout e as views existentes e organize os componentes reutilizáveis como partials ERB; os caminhos abaixo são nomes sugeridos para as telas, não instruções para criar rotas ou infraestrutura.

**Referência neste repositório:** `src/App.tsx` contém a prévia visual e o fluxo; `src/index.css` contém os tokens. As imagens estão em `public/media/`. Se houver uma captura ou referência fornecida junto a este guia, preserve sua composição antes de reinterpretar.

**Como usar este documento:** leia primeiro a identidade e os componentes. Depois monte as telas na ordem do percurso do paciente e, por último, as áreas profissional e administrativa. Quando uma tela remeter a um componente, reutilize o componente; não redesenhe o mesmo controle para cada contexto. As medidas são referências para o layout: preserve espaçamento e hierarquia, não alturas fixas em caixas que contêm texto.

### Mapa de navegação

| Origem | Ação | Destino ou resultado |
| --- | --- | --- |
| Qualquer tela | Marca “Entre, início” | Catálogo, no topo. |
| Catálogo | “Encontrar meu horário” | Título da seção de profissionais, na mesma página. |
| Cartão de profissional | “Ver perfil completo” / “Ver mais dias” | Expansões independentes no próprio cartão. |
| Agenda do catálogo | Selecionar um horário | Diálogo de agendamento → Minhas consultas após confirmação. |
| Cabeçalho / Minhas consultas | Criar cadastro | Cadastro do paciente → Minhas consultas. Na área profissional, o CTA equivalente abre o cadastro profissional. |
| Área profissional | Cadastrar profissional / Salvar perfil | Cadastro → Área profissional; a edição feita no painel retorna ao mesmo painel. |
| Consulta agendada | Entrar na sala / Reagendar / Desmarcar | Sala ou diálogo correspondente; voltar à visão de origem, paciente ou profissional. |
| Rodapé da demonstração | “Administração · demonstração” | Painel administrativo; adicionar ou remover não leva à visão clínica. |

## Identidade visual

| Papel | Especificação |
| --- | --- |
| Fundo principal | Areia clara `#FAF8F2`. Cabeçalho em branco quente `#FFFEFA`; cartões em `#FFFFFF`. |
| Texto | `#2C3025`; secundário `#54584B`. Não reduza a opacidade do texto para indicar hierarquia. |
| Marca e CTA | Oliva `#49573A` com texto branco; hover `#35412C`; fundo de seleção `#EAF0E1` com texto oliva. |
| Contornos | `#D8DACE`; foco em terracota `#815035`, com 2 px e afastamento de 2 px. Ponto do logotipo em `#986348`. |
| Agenda | Fundo `#F8F8F2`; botões de horário brancos; dia da semana alinhado com a sua coluna. |
| Cancelamento / erro | Fundo `#F6E8E1` e texto `#793F32`; erro de campo em `#823928`. Sempre acompanhado de texto. |
| Tipografia | **Fraunces** em marca e títulos, com itálico apenas em trechos editoriais. **DM Sans** no corpo, dados e controles. Título de hero 39–78 px, títulos internos 36–48 px, subtítulos de seção 28–32 px, nomes dos profissionais 26 px, corpo 14–16 px. Alternativas: Georgia e system-ui. |
| Espaçamento | Escala de 4, 8, 12, 16, 20, 24, 32 e 48 px. Conteúdo centralizado até 1280 px, com margens internas de 16 px no celular e 32–40 px no desktop. |
| Formas | Hero 26 px de raio, cartões 16 px, botões e campos 12 px, marcadores em cápsula. Bordas leves, sem sombras pesadas. |
| Iconografia | Ícones de linha fina, geralmente 16–22 px: folha, lupa, calendário, escudo, câmera e setas. Ícones decorativos não têm leitura duplicada. |

**Marca:** componha `entre.` em minúsculas, com símbolo de broto branco dentro de círculo oliva e ponto terracota. **Fotografia:** use `public/media/room.webp` no hero, com sofá à direita e espaço à esquerda para texto; aplique degradê areia mais opaco atrás do título, especialmente no celular. Use `portrait-1.webp`, `portrait-2.webp` e `portrait-3.webp` para Mariana Costa, Rafael Almeida e Beatriz Fernandes, respectivamente. Se faltar foto, mostre avatar neutro; se faltar hero, mantenha o fundo areia.

**Tom de voz:** português do Brasil, frases curtas e gentis. Prefira “Escolha seu horário”, “Sem vagas” e “O que você gostaria de compartilhar? (opcional)”. Não use urgência comercial, promessas terapêuticas, selos de verificação não comprovados ou linguagem que pressuponha um diagnóstico.

### Grade, escala e comportamento responsivo

| Largura disponível | Regras |
| --- | --- |
| A partir de 1024 px | Margem interna de 40 px no contêiner central. Cartão do catálogo com duas colunas: perfil flexível e agenda de até 420 px; gap de 32 px. Área profissional e administração em duas colunas equilibradas; sala em proporção aproximada 1,4:1. |
| De 768 a 1023 px | Margem interna de 32 px; mantenha o cabeçalho em uma linha somente se couber. Cards e painéis principais empilham, mas filtros e campos curtos podem continuar lado a lado. A sala usa largura total para o vídeo. |
| De 640 a 767 px | Margem interna de 32 px. Navegação em outra linha; não esconda links necessários. Formulários em duas colunas só para pares de campos curtos sem reduzir os alvos. |
| Abaixo de 640 px | Margem interna de 16 px; títulos quebram naturalmente; cards e formulários em uma coluna. Horários permanecem em três colunas quando cabem; cada coluna deve poder crescer em altura, sem cortar data nem rótulo. Grupos de botões podem quebrar ou empilhar. |

Alinhe bordas de cabeçalho, hero, catálogo e rodapé no mesmo contêiner. Use cerca de 24–32 px entre blocos grandes, 16–20 px entre grupos de cartão e 8–12 px entre controles próximos. Em telas internas, título e descrição ficam alinhados à esquerda, com até 62 caracteres de largura de leitura para o parágrafo. Use relógio de 24 horas e moeda `pt-BR`; mostre centavos quando existirem. Se precisar explicitar o fuso em uma apresentação estática, escreva “Horário de Brasília” e faça todas as datas e horários da mesma amostra seguirem essa referência.

## Componentes reutilizáveis

| Componente | Anatomia, variantes e estados |
| --- | --- |
| `marca` | Símbolo, palavra e ponto. Clicável no cabeçalho para voltar ao catálogo, com nome acessível “Entre, início”. |
| `cabecalho` e `rodape` | Cabeçalho com marca, “Encontrar profissionais”, “Minhas consultas”, “Área profissional” e botão de cadastro. Item atual com fundo menta e `aria-current`. No celular, navegação em uma segunda linha, com quebra. Rodapé com aviso de protótipo e atalho “Administração · demonstração”. |
| `titulo_de_pagina` | Sobretítulo oliva, um H1 em Fraunces e descrição em texto secundário. O título deve continuar identificável sem o sobretítulo. |
| `botao` | Primário oliva; secundário branco com contorno; terciário textual em oliva; destrutivo com rótulo explícito. Altura mínima de 44 px. Preveja normal, hover, foco, pressionado (para alternâncias) e indisponível. |
| `campo` | Rótulo visível acima, controle, orientação e erro abaixo. Variantes: texto, moeda, data, hora, select, textarea, checkbox e arquivo com miniatura. Não use placeholder como rótulo. Indique “(opcional)” onde aplicável. |
| `filtros_do_catalogo` | Busca por nome, tema ou abordagem, com ícone de lupa; select com “Todas as abordagens”; contador de resultados e ação “Limpar filtros” quando não houver correspondência. No desktop, busca ocupa cerca de dois terços da linha. |
| `cartao_profissional` | Avatar quadrado de 78 px, nome, “Psicologia · CRP”, abordagem, texto curto e marcadores de temas. “Ver perfil completo” expande o “Sobre mim” no próprio cartão, sem alterar a expansão da agenda. Perfil e agenda lado a lado no desktop; empilhados em telas menores. |
| `agenda_de_disponibilidade` | Título com calendário, preço por sessão e grade de três dias futuros, com dia da semana e `dd/mm`. Slots em ordem cronológica; botão `HH:mm` com nome acessível que inclua data e profissional. Dia vazio: “Sem vagas”. “Ver mais dias” expande datas posteriores sem substituir os três dias iniciais. Sem largura fixa no celular. |
| `consulta` | Nome da outra pessoa, data, horário, indicação “Online”, badge por extenso e ações conforme a visão. Variantes: paciente, profissional e administração (somente acompanhamento). Cancelada preserva contexto, mas sem ações de sessão. |
| `formulario_perfil_profissional` | Nome, CRP, abordagem, preço por sessão em reais, temas, “Sobre mim” e foto. Reutilize no cadastro, na edição e na inclusão pelo administrador. Duas colunas para campos curtos quando couber; texto e foto em linhas próprias. |
| `dialogo` | Título, botão “Fechar”, texto ou formulário e ações. Até 560 px no desktop, 92% da largura no celular, conteúdo rolável quando necessário. Feche com Escape, mantenha o foco dentro enquanto aberto e devolva-o ao acionador. Para remoção/cancelamento, foco inicial em “Voltar”. |
| `badge`, `aviso` e `estado_vazio` | Badge com rótulo (“Agendada”, “Cancelada”, “Ativo”, “Removido”); mensagem de sucesso sem depender de cor, anunciada com `role="status"`; erro junto ao campo; estado vazio em cartão com próximo passo quando fizer sentido. |
| `metrica` | Rótulo breve e valor em Fraunces. Três itens em linha quando houver espaço e empilhados no celular. O painel não precisa de gráfico decorativo. |
| `previa_da_sala` | Painel escuro oliva `#343D2E` em proporção 16:9, ícone de câmera, título, horário e indicação de simulação. Controles de câmera e microfone com texto do estado e `aria-pressed`; não acesse dispositivos. |

### Especificação de composição e estados

**01 · Marca, navegação e cabeçalho interno.** Símbolo de 36 × 36 px, ícone de 22 px, gap de 10 px e wordmark Fraunces Semibold de 33 px. Use borda inferior no cabeçalho, padding vertical de 12 px e controles de 44 px. Ordem visual e de foco no desktop: marca → navegação → cadastro. No celular, a linha da marca pode trazer o CTA no extremo direito e a navegação fica abaixo, sem carrossel horizontal; mantenha uma ordem de foco coerente com o layout. No rodapé, alinhe a marca pequena, o aviso “Protótipo com dados fictícios. Alterações somem ao recarregar.” e o atalho administrativo. No `titulo_de_pagina`, use 14 px semibold no sobretítulo, 36–48 px no H1 e 16 px na descrição; deixe cerca de 28 px antes do primeiro bloco de conteúdo.

**02 · Hero, selo e faixa de apoio.** Hero com raio 26 px e foto ocupando o bloco inteiro, por baixo do degradê e do conteúdo. Use cerca de 48–56 px de padding lateral e vertical no desktop e 24 px na lateral / 40 px na vertical no celular. O selo combina ícone de folha de 16 px e texto em 14 px; deixe 16 px entre ele e o H1. Limite a descrição a aproximadamente 414 px; coloque o CTA com seta 20 px abaixo dela. Faixa inferior com fundo `#F3F3E9`, leve contorno, 12 px de padding vertical e ícones de linha de 17 px. Não use a faixa como barra de links ou como conjunto de selos de garantia.

**03 · Botões, links e alternâncias.** Botão primário: altura mínima 44 px, 16 px de padding lateral, raio 12 px, DM Sans semibold 14 px, gap de 8 px para ícone. Secundário mantém tamanho e troca o preenchimento por branco com borda; terciário usa fundo transparente e realce menta no hover. A ação destrutiva deve dizer o que muda (“Confirmar cancelamento” ou “Confirmar remoção”); use terracota escura quando precisar diferenciá-la do CTA comum. Use links para navegar, botões para abrir diálogos ou mudar estado. Disabled deve continuar legível, em fundo `#D8DACE` e texto `#4B5144`; associe uma explicação visível nas ações que precisam de seleção. Não dependa de tooltip para nomear nenhum controle.

**04 · Campos e grupos de formulário.** Rótulo semibold de 14 px, afastamento de 6 px, input branco com borda de 1 px e altura mínima de 44 px; use 12–14 px de padding lateral e 12 px de raio. Textarea parte de 96 px e amplia na vertical. Use 16 px entre campos; em duas colunas, campos de texto longo e foto sempre ocupam toda a largura. Adote esta ordem visual de estados: normal → foco → preenchido válido → inválido → correção. No erro, preserve os valores digitados, marque o campo e explique abaixo em texto, associando a mensagem via `aria-describedby` e o estado via `aria-invalid`. Para arquivo, aceite apenas uma imagem de exemplo no layout: mostre miniatura de 64 px, nome do arquivo e opção “Trocar foto”; no erro mantenha a miniatura anterior. Checkbox deve começar desmarcado e ter rótulo clicável com área de pelo menos 44 px de altura.

**05 · Busca, filtro e contagem.** Rótulos acessíveis “Buscar por nome, tema ou abordagem” e “Filtrar por abordagem”; lupa à esquerda da busca e chevron à direita do select, ambos decorativos. A busca considera nome, tags e abordagem sem distinguir caixa ou acento. O select começa em “Todas as abordagens”; as opções são “Terapia Cognitivo-Comportamental”, “Psicanálise”, “Terapia Humanista” e “Outra”. Busca e filtro se combinam. Conte os resultados exibidos e alterne singular/plural (“1 profissional”, “0 profissionais”); anuncie a mudança sem levar o foco para a lista. “Limpar filtros” apaga os dois controles e deve manter um próximo alvo de foco na seção.

**06 · Avatar, cartão profissional e temas.** Borda de 1 px, fundo branco e padding de 20 px no celular / 24 px no desktop. Avatar de 78 × 78 px, raio 18 px, imagem centralizada em `cover`. Se quebrar, substitua por ícone de pessoa de 31 px em fundo menta; não mostre ícone de imagem quebrada. À direita: nome, metadado “Psicologia · CRP …” em 14 px, abordagem em oliva semibold. Abaixo: descrição breve de duas a três linhas quando o espaço permitir, seguida pelas tags em cápsula. Tags são informativas, não botões. “Ver perfil completo” passa a “Ver menos”; revele um trecho “Sobre mim” alinhado à descrição, separado por uma linha vertical leve. Permita nomes, abordagens e tags longos quebrarem.

**07 · Agenda pública e botão de horário.** Painel de raio 12 px e padding de 14–16 px. Linha inicial: ícone de calendário e “Horários disponíveis” à esquerda; `R$ 150 / sessão` à direita, com preço em destaque. Se não couber, preço em outra linha alinhada à esquerda. Depois use colunas iguais, gap de 8 px, dia em 14 px e botões de 44 px de altura, com borda e raio de 8 px. Um dia sem vagas ocupa a posição correspondente e mostra “Sem vagas”, não um botão desativado. Ordene primeiro por data, depois por hora; nunca desloque um horário para a coluna do dia vizinho. Se houver disponibilidade ainda hoje, mostre-a separadamente, sem eliminar nenhum dos próximos três dias. “Ver mais dias” só aparece se houver datas adicionais; ao abrir, acrescente linhas de datas à mesma agenda e troque o texto para “Mostrar menos dias”. Use `aria-expanded` e `aria-controls` tanto na agenda quanto no perfil, com IDs únicos por cartão.

**08 · Cartão de consulta, badges e lista.** Use padding de 16–20 px. No topo, nome em 16 px semibold; abaixo, data, horário e “Online” em 14 px. No canto direito, badge em cápsula, ou abaixo do nome se faltar largura. Variante do paciente mostra profissional; variante profissional mostra paciente; variante administrativa pode mostrar os dois, mas sem ações clínicas. Ações de consulta ativa ficam 12 px abaixo, nesta ordem: “Entrar na sala”, “Reagendar”, “Desmarcar”. Não reserve um espaço vazio para as ações em uma consulta cancelada. Separe `Agendada` (oliva sobre menta) de `Cancelada` (terracota sobre rosado) com rótulo escrito. Em lista, ordene por data e use gap de 12 px entre cartões. Apenas na visão profissional, o resumo opcional é um bloco expansível e começa fechado; se não houver resumo, omita esse bloco em vez de criar um aviso.

**09 · Agenda de edição e linhas administrativas.** Em lista de disponibilidade, cada linha tem data/hora e “Ocupado” ou botão “Remover”; separador horizontal de 1 px. Se a lista for longa, use região rolável identificada como “Horários cadastrados”, acessível por teclado, sem esconder o formulário de inclusão. Na lista de profissionais, cada linha tem nome, CRP e situação, com ação alinhada à direita e quebra possível para baixo. Métrica administrativa: cartão branco de padding 16 px, rótulo de 14 px e número de cerca de 40 px em Fraunces, sem ícone obrigatório.

**10 · Diálogo, mensagens de retorno e estado vazio.** Use superfície areia, raio de 24 px, padding de 20 px no celular e 28 px no desktop, título Fraunces de 30 px, close explícito de 44 × 44 px e backdrop escuro semitransparente. Altura máxima de cerca de 90% da janela, com rolagem interna; se os botões quebrarem em duas linhas, preserve a ordem. Ao abrir um formulário, foque o primeiro campo ou o título se houver explicação essencial; em confirmação destrutiva, foque “Voltar”. Ao fechar, devolva foco ao acionador; se ele sumir, foque o título da lista. Para sucesso, use bandeja menta com ícone de check e texto visível; para falha de envio, mensagem perto da ação sem apagar os campos. Vazio usa o mesmo painel dos cartões, sem placeholder de carregamento. Exemplo: “Nenhuma consulta por aqui ainda.” seguido de indicação só quando houver próximo passo claro.

**11 · Prévia de vídeo, controles e prancheta.** O painel 16:9 tem raio 16 px, fundo oliva escuro e conteúdo branco centralizado: câmera de cerca de 34 px, título Fraunces de 30 px e legenda DM Sans de 14 px. Abaixo, botões com texto “Microfone: desligado (simulação)” e “Câmera: desligada (simulação)”; ao alternar, atualize rótulo, aparência e `aria-pressed`. “Sair da sala” é explícito e não substitui o botão Voltar da tela. Prancheta em cartão branco com padding de 20 px e espaçamento de 16 px. Transcrição manual de exemplo fica invisível e fora da ordem de foco até a opção simulada ser marcada.

## Telas e fluxos

### 1. Catálogo · `/`

1. Cabeçalho global.
2. Hero com selo “Psicologia online”, texto **“Um espaço para cuidar de você.”**, segunda parte em itálico oliva, e subtítulo “Encontre profissionais de psicologia e escolha um horário que combine com a sua rotina.” O CTA “Encontrar meu horário” leva à seção do catálogo, sem trocar de página.
3. Faixa de apoio: “Atendimento online”, “Espaço de escuta e respeito” e “Escolha seu horário”.
4. Seção “Encontre seu profissional”: contador, busca, filtro e lista vertical de cartões. Use ao menos três perfis fictícios; varie abordagem, temas, preço e disponibilidade. Por exemplo, Mariana Costa (TCC, ansiedade, autoestima, R$ 150), Rafael Almeida (Psicanálise, estresse, relacionamentos, R$ 180) e Beatriz Fernandes (Terapia Humanista, autoconhecimento, luto, R$ 160).
5. Cards inicialmente compactos. “Ver perfil completo” e “Ver mais dias” são controles independentes. Selecionar um horário abre o agendamento, com profissional, data e hora já preenchidos.

**Composição desktop:** abaixo do cabeçalho, deixe 28 px até o hero. Depois do hero, deixe 16 px até a faixa de apoio e 32 px até o catálogo. O catálogo começa com um sobretítulo “CATÁLOGO DE PROFISSIONAIS”, precedido de um ponto oliva. Título e descrição ficam à esquerda, contagem à direita. Filtros começam 16 px abaixo; o primeiro cartão fica 16 px após os filtros. **Celular:** permita quebra natural no H1, preserve o fundo atrás do texto e deixe a contagem abaixo do título quando necessário. Nos cartões, a agenda vem após o link de perfil. **Variantes para demonstrar:** catálogo padrão, busca sem resultados, perfil expandido, agenda expandida, dia sem vagas e avatar ausente.

### 2. Cadastro do paciente · `/cadastro/paciente`

Pode ser página ou diálogo aberto pelo cabeçalho. Título “Cadastro do paciente”, aviso “Cadastro de demonstração. Não informe dados reais.”, campo “Seu nome fictício” e ação “Salvar e ver minhas consultas”. Após concluir, mostre confirmação e abra **Minhas consultas**. Na prévia, não solicite senha, CPF ou dados clínicos; o resumo opcional fica no agendamento.

**Ordem:** título → aviso → rótulo “Seu nome fictício” → campo → botão. Se virar página em Rails, centralize um cartão de até 560 px e inclua link de volta ao catálogo; em diálogo, use o botão Fechar. Estado editável: “Meu cadastro” abre o mesmo formulário com nome preenchido. Erro de campo vazio: “Informe um nome fictício para continuar.” Sucesso: “Cadastro de demonstração atualizado.” O CTA fica alinhado ao início em telas largas e pode ocupar toda a largura no celular.

### 3. Cadastro do profissional · `/cadastro/profissional`

Pode ser página ou diálogo a partir da área profissional. Título “Cadastro profissional”; reutilize `formulario_perfil_profissional`, com rótulos claros e prévia de foto. Use “Cadastrar profissional” como ação principal. Finalize com retorno à área profissional. A variante administrativa usa “Adicionar profissional” e volta ao painel.

**Ordem e campos do partial:**

| Campo | Controle e preenchimento de exemplo |
| --- | --- |
| Nome completo | Texto obrigatório; `Mariana Costa`. |
| Registro CRP | Texto obrigatório; hint “Ex.: 06/123456”. Preserve zeros e barra, não use campo numérico. |
| Abordagem | Select obrigatório com as abordagens do catálogo. |
| Valor por sessão (R$) | Campo monetário obrigatório; exemplo `150,00`, com erro legível se estiver vazio, zerado ou negativo. |
| Temas de atendimento (opcional) | Texto; hint “Separe os temas por vírgulas”. Exemplo “Ansiedade, Autoestima”. |
| Sobre mim | Textarea obrigatória; hint “Apresente sua forma de atendimento em poucas frases.” Sem contador, a menos que haja limite no projeto de destino. |
| Foto de perfil (opcional na prévia) | Seletor de imagem, miniatura e fallback; exemplo “Escolha uma imagem de até 5 MB.” |

Em tela larga, faça duas linhas de pares (nome/CRP e abordagem/valor), depois três linhas completas (temas, sobre mim, foto). No celular mantenha a mesma ordem em uma única coluna. Ao editar, mostre todos os dados atuais e a foto antes de salvar. Ao criar, campos vazios, sem preencher nada com dados reais; exemplos ficam nas instruções ou na amostra de documentação.

### 4. Agendamento e ações da consulta

- **Agendar consulta:** diálogo com nome do profissional, formato online, valor por sessão e destaque para dia e hora. Campo de nome fictício (preenchido se já houver cadastro) e área de texto “O que você gostaria de compartilhar? (opcional)”, com aviso para não inserir informações reais. Ação “Confirmar agendamento”. Sucesso leva a **Minhas consultas**; se o horário não estiver mais disponível, sinalize e permita escolher outro.
- **Reagendar consulta:** mostre o horário atual e um seletor de novas vagas do mesmo profissional. Não ofereça horários ocupados ou passados. “Confirmar novo horário” só fica disponível com escolha válida. Se não houver vagas, preserve a consulta existente e explique isso.
- **Desmarcar consulta:** confirmação “Desmarcar consulta?”, explique que a consulta será cancelada. Ações “Voltar” e “Confirmar cancelamento”. Na simulação, o card passa a “Cancelada” e o horário volta a aparecer no catálogo.

| Diálogo | Ordem visual | Estado de exceção e retorno |
| --- | --- | --- |
| Agendar consulta | Título → `Mariana Costa · Atendimento online · R$ 150 por sessão` → bloco menta com dia e hora → nome fictício → resumo opcional → botão. | “Esse horário não está disponível. Escolha outro.” Preserve nome e resumo enquanto se escolhe uma alternativa na demonstração. Sucesso: “Consulta agendada na demonstração.” |
| Reagendar consulta | Título → profissional → “Horário atual” → select “Escolha um horário disponível” → confirmação. As opções mostram data e hora juntas. | Sem novas vagas: “Não há outros horários disponíveis no momento. Sua consulta foi mantida.” Após confirmar, feedback “Consulta reagendada.” na lista de origem. Fechar sem confirmar não altera o horário. |
| Desmarcar consulta | Título → identificação da consulta e data/hora → “A consulta será cancelada e o horário voltará a aparecer no catálogo.” → Voltar → Confirmar cancelamento. | Ao voltar, não altere o cartão. Ao confirmar, mostre “Consulta desmarcada.” e badge “Cancelada”. |

### 5. Área do paciente · `/minhas-consultas`

Título **“Minhas consultas”**. Mostre apenas as consultas desse papel de demonstração, com data e horário, profissional e status; não transforme esta página em um painel clínico. Nas agendadas, mostre “Entrar na sala”, “Reagendar” e “Desmarcar”. Nas canceladas, mantenha apenas o registro visual. Estado vazio: “Nenhuma consulta por aqui ainda.”, com CTA “Encontrar profissionais”.

**Ordem:** cabeçalho → mensagem de retorno, se houver → sobretítulo “Área do paciente” → H1 → descrição breve (“Olá, [nome fictício]. Acompanhe seus agendamentos por aqui.”) → CTA de cadastro somente se ainda não houver nome → lista ou vazio → “Encontrar profissionais” → rodapé. A lista usa toda a área de conteúdo e não ganha navegação lateral ou indicadores. No celular, o status pode cair para a linha seguinte e ações quebram sem reduzir seus alvos. Demonstre vazio, uma consulta ativa e uma cancelada; a consulta cancelada não traz link para a sala.

### 6. Área profissional · `/profissional`

Título **“Seu espaço de trabalho”**. No desktop, duas colunas para **Perfil profissional** e **Disponibilidade**; no celular, uma coluna. Abaixo, **Meus atendimentos**.

- **Perfil:** campos reutilizados do cadastro, foto atual e ação “Salvar perfil”.
- **Disponibilidade:** campos “Dia” e “Horário”, botão “Adicionar horário” e lista cronológica. Marque “Ocupado” por escrito; “Remover” apenas em horários livres. Preveja estados para agenda vazia, horário passado e duplicado.
- **Atendimentos:** nome fictício do paciente, data/hora, estado e ações de sala, reagendamento e cancelamento. Se houver resumo, mantenha-o recolhido em “Resumo compartilhado pelo paciente”; não exiba esse conteúdo em outras visões. Um seletor de perfis fictícios é permitido só para demonstração.

**Ordem:** cabeçalho → retorno, se houver → sobretítulo “Área profissional” e H1 → seletor “Perfil de demonstração” com ação “Cadastrar profissional” → cartões de perfil e disponibilidade → seção “Meus atendimentos”. No desktop os dois cartões superiores começam na mesma altura; no celular o perfil vem antes da agenda. Cada cartão usa padding de 20 px, título Fraunces de 30 px e espaçamento de 16 px antes do conteúdo.

**Estados para ilustrar:** perfil preenchido, salvamento (“Perfil atualizado.”), erro de foto, agenda vazia (“Nenhum horário futuro cadastrado.”), horário duplicado (“Esse horário já está na sua agenda.”), dia/hora no passado (“Escolha um horário futuro.”), linha livre removível e linha ocupada. Se não houver profissional no cenário de demonstração, mantenha o título e o CTA “Cadastrar profissional” em vez de mostrar um formulário sem dados. Nos atendimentos, mostre um exemplo de resumo recolhido, um aberto e um card sem resumo.

### 7. Sala de atendimento · `/consultas/:id/sala`

Inclua “Voltar às consultas”, título **“Sala de atendimento”** e aviso “Esta é uma sala de demonstração. Nenhuma chamada, áudio ou vídeo será transmitido.” No desktop, painel de vídeo à esquerda e anotações à direita; no celular, controles logo abaixo do vídeo e anotações em seguida.

- **Ambas as visões:** prévia do vídeo e controles simulados de microfone, câmera e saída. Diferencie ligado e desligado por texto.
- **Somente visão profissional:** cartão “Anotações da sessão”, área de texto e “Salvar rascunho”. Um controle claramente nomeado “Simular consentimento para transcrição” revela o campo de transcrição manual de exemplo. Não anuncie que um áudio foi gravado ou que uma transcrição foi gerada. Use conteúdo fictício ou deixe os campos vazios.
- **Sem consulta selecionada:** “Abra a sala a partir de uma consulta agendada.” e botão de voltar.

**Ordem e composição:** “Voltar às consultas” → sobretítulo “Atendimento online” → H1 → aviso de simulação → vídeo → controles. O painel da visão profissional fica ao lado do vídeo só no layout largo; no celular vem depois dos controles, sem barra fixa que esconda conteúdo. Use “Sua sessão online” no painel e “Prévia de chamada · [hora]” como legenda. Na visão do paciente, não deixe uma coluna vazia de anotações: use a largura disponível para vídeo e controles. Na visão profissional, ordem da prancheta: título → aviso “Use apenas exemplos fictícios. Esta prévia não grava nem transcreve áudio.” → “Anotações de exemplo” → opção simulada de consentimento → campo condicional “Transcrição manual de exemplo” → “Salvar rascunho”. Feedback: “Rascunho atualizado nesta prévia.” Demonstre câmera/microfone em ambos os estados e transcrição recolhida e revelada; nenhum desses estados deve acionar permissões do navegador.

### 8. Administração · `/administracao`

Título **“Painel administrativo”** e três métricas: “Profissionais ativos”, “Consultas agendadas” e “Consultas canceladas”. Abaixo, duas áreas: **Profissionais** e **Atendimentos por profissional**, lado a lado no desktop e empilhadas no celular.

- A lista de profissionais mostra nome, CRP e situação; oferece “Adicionar”, “Remover” e, na variante removida, “Reativar”. A remoção exige confirmação e explica o efeito da simulação sobre consultas marcadas.
- Agrupe consultas por profissional. Mostre somente dados administrativos fictícios: identificação, data, horário e status. Não inclua resumo, anotações, transcrição nem acesso à sala. Números e estados devem bater com o cenário exibido.

**Ordem:** título e descrição (“Gerencie os perfis do catálogo e acompanhe as consultas, sem acesso ao conteúdo das sessões.”) → três métricas → cartão “Profissionais” com “Adicionar” no cabeçalho → “Atendimentos por profissional”, agrupando por nome. No desktop as métricas são três colunas e os painéis abaixo são duas; no celular, métricas e painéis empilham, e as ações de uma linha continuam junto do respectivo profissional. Quando não houver consultas, mantenha o título e mostre “Nenhuma consulta por aqui ainda.”; contador zero não deve sumir.

**Ações:** “Adicionar” abre a variante administrativa do formulário profissional. “Remover” abre “Remover profissional?” com nome, situação e aviso “O perfil sairá do catálogo e as consultas agendadas com este profissional serão canceladas nesta prévia.”; botões “Voltar” e “Confirmar remoção”. Após confirmar, altere a situação para “Removido”, mantenha o histórico visual e ofereça “Reativar”; reativar o perfil não reativa consultas já canceladas. Em cada variação, mostre métricas e listas coerentes com o mesmo conjunto fictício.

## Entrega e revisão visual

- Mostre cada tela em desktop (1440 px) e celular (390 px); revise também a leitura a 320 px e com zoom de 200%. Não permita sobreposição nem rolagem horizontal.
- Use conteúdo preenchido e exemplos de estado vazio, cancelamento, erro de campo, ausência de horários e imagem indisponível. Use datas próximas do dia atual na prévia interativa; não fixe datas antigas.
- Garanta contraste AA de 4,5:1 para texto normal, alvos de 44 px, foco visível, navegação por teclado, link “Pular para o conteúdo”, hierarquia de títulos e movimento reduzido. Não comunique estado apenas por cor.
- Confira o percurso **catálogo → escolher horário → agendar → minhas consultas → reagendar ou desmarcar**. Revise também os papéis profissional, paciente e administração sem misturar ações ou informações clínicas.
- Se a entrega for para Rails, mantenha os tokens em um único arquivo de estilos, um layout compartilhado e partials para componentes repetidos. Preserve a separação entre layout, tela, componente e dados fictícios; não inclua infraestrutura neste handoff visual.

### Organização sugerida em views ERB

Use nomes de arquivo já existentes no projeto quando houver equivalentes. Este mapa descreve só a estrutura visual, não obriga a criar um projeto:

| Camada | Convenção sugerida |
| --- | --- |
| Layout | `app/views/layouts/application.html.erb`: marca e cabeçalho, link de pular, conteúdo principal e rodapé. |
| Telas | Views separadas para catálogo, cadastro do paciente, cadastro profissional, minhas consultas, área profissional, sala e administração. Cada view monta seções e escolhe variantes dos partials; nenhum token visual fica espalhado entre elas. |
| Partials globais | `_marca`, `_cabecalho`, `_rodape`, `_titulo_de_pagina`, `_botao`, `_campo`, `_dialogo`, `_badge`, `_aviso` e `_estado_vazio`. |
| Partials de domínio | `_hero`, `_faixa_de_apoio`, `_filtros_do_catalogo`, `_cartao_profissional`, `_agenda_de_disponibilidade`, `_horario`, `_consulta`, `_formulario_perfil_profissional`, `_linha_de_disponibilidade`, `_linha_de_profissional`, `_metrica`, `_previa_da_sala` e `_anotacoes_da_sessao`. |
| Variantes | `consulta`: paciente/profissional/admin, agendada/cancelada; `dialogo`: cadastro/agendamento/reagendamento/cancelamento/remoção; `campo`: normal/invalidado; `aviso`: sucesso/erro/informativo. Passe os dados de exemplo e a variante à view em vez de duplicar markup. |

### Checklist de amostras para a IA entregar

1. **Catálogo:** padrão em desktop e celular; busca vazia; as duas expansões juntas; um dia sem vagas; fallback de foto.
2. **Cadastros:** paciente vazio e com erro; profissional vazio e preenchido; foto ausente e com miniatura; edição existente.
3. **Consultas:** agendar, reagendar com e sem vagas, confirmar cancelamento; lista do paciente vazia, com agendada e com cancelada.
4. **Área profissional:** perfil salvo, agenda vazia/livre/ocupada, erro de duplicidade e atendimento com resumo fechado/aberto.
5. **Sala:** visão paciente, visão profissional com transcrição recolhida e revelada, e estado sem sessão; microfone e câmera simulados ligados/desligados.
6. **Administração:** painel com dados, sem consultas, profissional removido, diálogo de remoção e inclusão com o formulário reutilizado.
7. **Acessibilidade visual:** foco no primeiro controle, modal com foco contido, rótulo de cada alternância, texto longo quebrando sem cortar, navegação usável a 320 px e no zoom de 200%.
