#import "@local/abntyp-ufla:0.1.0": *

#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

// ───────────────────────── Dados do documento (preencher) ─────────────────────────
#let titulo-doc = "Especificação de Requisitos de Software"
#let subtitulo-doc = "API REST e interface web para controle de contratos, pagamentos, Cooperados e despesas de uma cooperativa de transportes"
#let projeto-doc = "Projeto de disciplina: API REST e interface web para cooperativa de transportes"
#let instituicao-doc = "Universidade Federal de Lavras"
#let autores-doc = ((name: "Arthur Valadares Campideli", qualification: "Discente"),
(name: "Júlia Ribeiro Souza", qualification: "Discente"),)
#let local-doc = "Lavras"
#let ano-doc = 2026

// ───────────────────────── Formatação ABNT (NBR 10719, 14724, 6024, 6027, 6028) ─────────────────────────
// O modelo `relatorio` aplica: A4; margens 3/2/3/2 cm; Liberation Serif 12; entrelinhas 1,5;
// recuo de 1,25 cm; títulos numerados (primários em caixa-alta e negrito).
#show: relatorio.with(
  titulo: titulo-doc,
  subtitulo: subtitulo-doc,
  titulo-projeto: projeto-doc,
  instituicao: instituicao-doc,
  autores: autores-doc,
  local: local-doc,
  ano: ano-doc,
  fonte: "Liberation Serif",
)

// Ajustes complementares de ilustrações e tabelas (NBR 14724 e IBGE)
#set figure.caption(position: top, separator: [ – ])
#show figure.caption: set text(size: 10pt)
#show figure.where(kind: table): set figure(supplement: [Quadro]) // conteúdo textual = quadro
#show figure.where(kind: table): set block(breakable: true)
#show figure: it => {
  it
  align(center, text(size: 10pt)[Fonte: Elaborado pelos autores.])
  v(0.8em)
}
#show heading: it => if it.level == 1 { it } else { block(sticky: true, it) } // subtítulo não fica sozinho no fim da página
#show raw: set text(size: 10pt)
#show table: set par(first-line-indent: 0pt, leading: 0.55em, justify: false)
#show table: it => { show raw: set text(size: 8.5pt); it }
#set table(stroke: 0.4pt + luma(130), inset: 5pt, align: left)
#set list(spacing: 0.9em)

#let soft = luma(232)
#let ink = luma(20)
#let accent = rgb("#1f4e79")
#let nstyle = (node-stroke: 0.6pt, edge-stroke: 0.6pt, node-inset: 5pt)
// Diagrama padrão: fonte reduzida. Obs.: `spacing` do fletcher é o vão entre células.
#let dg(..args) = {
  show raw: set text(size: 7pt)
  set par(justify: false, first-line-indent: 0pt, leading: 0.55em)
  text(size: 8pt, hyphenate: false, diagram(..nstyle, ..args))
}
#let head-fill = (_, y) => if y == 0 { soft }
#let tt(body) = text(size: 9pt, body)

// Tabela de requisitos: (id, descrição, prioridade, atores, regras)
#let rf(id, desc, prio, ator, rn) = (raw(id), desc, prio, ator, rn)
#let reqs(..rows) = {
  set text(size: 9pt)
  table(
    columns: (auto, 1fr, auto, auto, auto),
    align: (left, left, center, left, left),
    fill: head-fill,
    table.header[*ID*][*Requisito*][*Prio.*][*Ator(es)*][*Regras*],
    ..rows.pos().flatten(),
  )
}

// ───────────────────────── Elementos pré-textuais ─────────────────────────
#report-cover(
  // a logo entra acima do nome da instituição
  instituicao: [#logo-ufla(largura: 4cm) \ #v(0.4cm) #instituicao-doc],
  titulo: titulo-doc,
  subtitulo: subtitulo-doc,
  ano: ano-doc,
)
#report-title-page(
  instituicao: instituicao-doc,
  titulo-projeto: projeto-doc,
  titulo: titulo-doc,
  subtitulo: subtitulo-doc,
  autores: autores-doc,
  local: local-doc,
  ano: ano-doc,
)

#resumo-relatorio(
  palavras-chave: ("Engenharia de requisitos", "API REST", "Interface web", "Cooperativa de transportes", "Contratos", "Git Flow"),
)[
  Este relatório formaliza os requisitos de um sistema composto por uma API REST e uma interface web para apoiar a gestão de uma cooperativa de transportes, cujo contrato de prestação de serviço é firmado entre Cliente e Cooperado, cabendo à cooperativa intermediar a cobrança, reter uma taxa configurável por contrato e repassar o valor líquido ao Cooperado. O levantamento foi conduzido por entrevistas estruturadas com perguntas de múltipla escolha, em quatro rodadas iniciais e uma quinta rodada de decisões de arquitetura e design (42 perguntas, complementadas pelas decisões D38–D42), e resultou em regras de negócio, requisitos funcionais e não funcionais, casos de uso, modelo de dados com sete tabelas (seis de domínio e uma técnica de sessão), contrato de recursos da API, requisitos da interface web, matriz de permissões por perfil (administrador, financeiro, motorista e cliente) e critérios de aceitação. O desenvolvimento adota o modelo em cascata e quatro repositórios de produto (contrato, backend, front-end e infraestrutura), além deste repositório âncora de documentação, com Git Flow adaptado em backend e front-end, _trunk-based_ em contrato e infraestrutura e PostgreSQL 18 como banco de dados. O documento serve de referência única para projeto, implementação e testes, atendendo às exigências acadêmicas de um CRUD de uma tabela e de CRUDs que relacionam ao menos três tabelas.
]

#lista-ilustracoes()

#align(center, text(weight: "bold", size: 12pt)[LISTA DE QUADROS])
#v(1.5em)
#outline(title: none, target: figure.where(kind: table))
#pagebreak()

#lista-siglas((
  "ABNT": "Associação Brasileira de Normas Técnicas",
  "API": "Application Programming Interface",
  "CORS": "Cross-Origin Resource Sharing",
  "CRUD": "Create, Read, Update, Delete",
  "DER": "Diagrama Entidade-Relacionamento",
  "HTTP": "Hypertext Transfer Protocol",
  "JSON": "JavaScript Object Notation",
  "RBAC": "Role-Based Access Control",
  "REST": "Representational State Transfer",
  "RF": "Requisito Funcional",
  "RN": "Regra de Negócio",
  "RNF": "Requisito Não Funcional",
  "SPA": "Single-Page Application",
  "SQL": "Structured Query Language",
  "UC": "Caso de Uso (Use Case)",
))

// Sumário (NBR 6027): indicativos numéricos, seções primárias em caixa-alta e negrito.
// Definido aqui porque o `sumario()` do pacote omite a numeração nas versões recentes do Typst.
#let sumario-abnt() = {
  align(center, text(weight: "bold", size: 12pt)[SUMÁRIO])
  v(1.5em)
  set par(first-line-indent: 0pt, justify: false, leading: 0.65em)
  show outline.entry: it => {
    let lvl = it.level
    let pref = if it.prefix() != none { [#it.prefix()#h(0.6em)] } else { [] }
    let txt = [#pref#it.body()]
    let shown = if lvl == 1 { text(weight: "bold", upper(txt)) }
      else if lvl == 2 { upper(txt) }
      else if lvl == 3 { text(weight: "bold", txt) }
      else { txt }
    if lvl == 1 { v(0.5em) }
    block(link(it.element.location(), [#h((lvl - 1) * 1em)#shown#box(width: 1fr, it.fill)#it.page()]))
  }
  outline(title: none, depth: 3, indent: 0pt)
  pagebreak()
}
#sumario-abnt()

// Numeração arábica a partir da introdução (NBR 14724)
#counter(page).update(1)
#set page(numbering: "1", number-align: top + right)

// ───────────────────────── 1. Introdução ─────────────────────────
= Introdução

== Propósito e escopo
Este documento formaliza os requisitos do sistema de apoio à gestão de uma cooperativa de transportes, composto por uma *API REST* e por uma *interface web* que a consome, desenvolvido como projeto da disciplina de banco de dados/desenvolvimento de APIs. Ele é a referência única para projeto, implementação e testes (modelo em cascata, @sec-processo) e é o artefato de saída da fase de levantamento; as decisões de arquitetura e de engenharia que refinam este documento estão consolidadas no *Design de Software* (`gcc188-docs/Design/Design.typ`). A organização dos requisitos segue as recomendações de engenharia de requisitos da norma ISO/IEC/IEEE 29148 (ISO/IEC/IEEE, 2018).

O sistema cobre: cadastro e controle de acesso de usuários; cadastro de Cooperados e Clientes; contratos entre Cliente e Cooperado com ciclo de aprovação; pagamentos programados com baixa e repasse manuais; despesas da cooperativa e dos Cooperados; e consultas/relatórios financeiros. A interface web oferece a cada perfil as telas de acesso a essas funções.

== Minimundo
A cooperativa reúne motoristas autônomos (*Cooperados*) que prestam serviços de transporte a *Clientes*. O contrato de prestação é firmado *entre o Cliente e o Cooperado*; a cooperativa não é parte do contrato, mas intermedeia o fluxo financeiro: recebe o pagamento do cliente, retém a *taxa da cooperativa* e repassa o *valor líquido* ao Cooperado. A taxa é definida por contrato, em percentual ou em valor fixo.

A cooperativa *não administra os veículos* dos Cooperados; portanto, veículos não são modelados. Quatro perfis interagem com o sistema: administrador da cooperativa, financeiro, motorista (Cooperado) e cliente (somente consulta).

== Fora de escopo
- Cadastro e gestão de veículos, manutenção ou rotas.
- Integração com meios de pagamento, bancos ou emissão fiscal: toda baixa e todo repasse são registrados manualmente.
- Aplicativo móvel nativo, envio de e-mail e recuperação de senha por e-mail (a redefinição é feita pelo administrador, com senha temporária e troca obrigatória no primeiro acesso) e projeto visual (identidade visual, protótipos de alta fidelidade); a interface web é especificada por requisitos funcionais e de qualidade, não por padrão estético.
- Abatimento automático de despesas do Cooperado no repasse (despesas são informativas, ver RN09).

== Glossário
#figure(
  table(
    columns: (auto, 1fr),
    fill: head-fill,
    table.header[*Termo*][*Definição*],
    [Cooperativa], [Entidade que intermedeia cobrança e coleta de taxa; é o "dono" do sistema.],
    [Cooperado], [Motorista associado; prestador do serviço e parte do contrato.],
    [Cliente], [Contratante do serviço de transporte; parte do contrato.],
    [Contrato], [Acordo entre um Cliente e um Cooperado, com valor, modalidade de pagamento e taxa.],
    [Taxa], [Valor retido pela cooperativa; percentual sobre o pagamento ou valor fixo por pagamento.],
    [Baixa], [Registro manual de que o cliente pagou uma parcela à cooperativa.],
    [Repasse], [Registro manual de que a cooperativa transferiu o valor líquido ao Cooperado.],
    [Valor bruto / líquido], [Bruto: valor cobrado do cliente. Líquido: bruto menos a taxa.],
    [RBAC], [_Role-Based Access Control_: autorização por papel do usuário.],
    [Interface web], [Aplicação executada no navegador (SPA) que consome a API e apresenta as funções a cada perfil.],
  ),
  caption: [Glossário do domínio.],
)

// ───────────────────────── 2. Processo ─────────────────────────
= Processo de desenvolvimento <sec-processo>

== Modelo em cascata
Adota-se o modelo *cascata* (_waterfall_) com fases bem definidas e marcos de aprovação ao fim de cada uma. Como o escopo é pequeno, estável e acadêmico, as fases são sequenciais; admite-se retorno controlado à fase anterior quando uma inconsistência é detectada (realimentação de Royce) (ROYCE, 1970; PRESSMAN; MAXIM, 2016), sempre registrando a mudança neste documento.

#figure(
  dg(
    spacing: (0.35cm, 0.5cm),
    node((0,0), [*1. Requisitos*\ levantamento e\ especificação], name: <f1>, width: 2.9cm),
    node((1,1), [*2. Projeto*\ DER, arquitetura,\ contrato da API], name: <f2>, width: 2.9cm),
    node((2,2), [*3. Implementação*\ código em ramos\ curtos, CI e PR], name: <f3>, width: 2.9cm),
    node((3,3), [*4. Verificação*\ testes, contrato\ e homologação], name: <f4>, width: 2.9cm),
    node((4,4), [*5. Entrega*\ _release_, tag e\ documentação], name: <f5>, width: 2.9cm),
    edge(<f1>, (0,1), <f2>, "-|>"),
    edge(<f2>, (1,2), <f3>, "-|>"),
    edge(<f3>, (2,3), <f4>, "-|>"),
    edge(<f4>, (3,4), <f5>, "-|>"),
    edge(<f2>, (1,0), <f1>, "--|>", stroke: 0.5pt + luma(110)),
    edge(<f3>, (2,1), <f2>, "--|>", stroke: 0.5pt + luma(110)),
    edge(<f4>, (3,2), <f3>, "--|>", stroke: 0.5pt + luma(110)),
    edge(<f5>, (4,3), <f4>, "--|>", stroke: 0.5pt + luma(110)),
  ),
  caption: [Modelo em cascata; setas tracejadas indicam realimentação para a fase anterior.],
)

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    fill: head-fill,
    align: left,
    table.header[*Fase*][*Artefatos de saída*][*Onde vive no Git*][*Critério de saída (marco)*],
    [1\. Requisitos], [Este documento; glossário; regras de negócio; casos de uso.], [`gcc188-docs`, `master` (PR de `docs/*`).], [Documento aprovado pelo stakeholder.],
    [2\. Projeto], [Design; DER e dicionário de dados; arquitetura em módulos; contrato OpenAPI; matriz de permissões.], [Design em `gcc188-docs`; contrato em `gcc188-api-contract` (`master`, PR de ramos curtos).], [Modelo e contrato da API revisados e pacotes publicados.],
    [3\. Implementação], [Código da API (`gcc188-backend`), da interface web (`gcc188-front`), da infraestrutura (`gcc188-infra`), _migrations_ e testes unitários.], [Backend e front em `develop` (PR de `feat/*`, `fix/*` etc.); contrato e infraestrutura em `master` (PR de ramos curtos).], [Todos os RF essenciais implementados e CI verde nos quatro repositórios de produto.],
    [4\. Verificação], [Testes de integração, contrato, testes ponta a ponta, desempenho e backup/restauração; correções.], [`gcc188-infra/e2e` e CI de cada repositório; PR de release promovido de `develop` para `master` em backend/front.], [Critérios de aceitação cumpridos; CA-14 e CA-15 verificados.],
    [5\. Entrega], [Versão estável, _tag_ semântica, `CHANGELOG.md`, imagens e documentação.], [Release Please e tag `vX.Y.Z` nos quatro repositórios de produto; baseline manual `vX.Y.Z` em `gcc188-docs`.], [Entrega e demonstração.],
  ),
  caption: [Fases, artefatos e relação com o controle de versão.],
)

== Fluxo de ramificação (Git Flow adaptado e _trunk-based_) <sec-ramos>
O projeto adota quatro repositórios de produto — `gcc188-api-contract`, `gcc188-backend`, `gcc188-front` e `gcc188-infra` — além de `gcc188-docs`, repositório âncora da documentação. O modelo de ramificação é adaptado ao ciclo de vida de cada repositório: _Git Flow_ adaptado (DRIESSEN, 2010) em backend e front-end, _trunk-based_ protegido em contrato e infraestrutura, e _trunk-based_ com baselines manuais em documentação. O prefixo `feature/*` não é usado; todos os ramos de trabalho são curtos (vida-alvo de até dois dias úteis) e entram por _pull request_ com verificações obrigatórias.

#let lane(y, label) = node((-1, y), text(size: 7.5pt, weight: "bold")[#label], stroke: none, inset: 0pt)
#let cm(pos, name) = node(pos, [], name: name, shape: circle, radius: 3.4pt, inset: 0pt, fill: ink, stroke: none)
#let tag(pos, name, label) = node(pos, text(size: 6.5pt)[#label], name: name, shape: fletcher.shapes.pill, inset: 3pt, fill: white)
#let ln = 1.1pt
#let br = 0.6pt

#figure(
  dg(
    spacing: (0.8cm, 0.55cm),
    lane(0, [master]), lane(1, [develop]), lane(2, [ramos\ curtos]),
    // fluxo adaptado (backend/front)
    cm((0,0), <m0>), tag((10,0), <m1>, [vX.Y.Z]),
    cm((0,1), <d0>), cm((3,1), <d1>), cm((6,1), <d2>), cm((10,1), <d3>),
    edge(<d0>, <d1>, "-", stroke: ln), edge(<d1>, <d2>, "-", stroke: ln), edge(<d2>, <d3>, "-", stroke: ln),
    cm((1,2), <w0>), cm((2,2), <w1>),
    edge(<w0>, <w1>, "-", stroke: ln),
    edge(<d0>, <w0>, "-|>", stroke: br), edge(<w1>, <d1>, "-|>", stroke: br),
    // promoção e retorno
    edge(<d2>, <m1>, "-|>", stroke: br, label: [PR de release], label-side: left),
    edge(<m1>, <d3>, "-|>", stroke: br, label: [retorno], label-side: right),
    // tronco protegido (contrato/infra/docs)
    cm((8,0), <t0>), tag((12,0), <t1>, [vX.Y.Z]),
    edge(<m1>, <t0>, "-", stroke: ln), edge(<t0>, <t1>, "-", stroke: ln),
    edge((10,0), (10,0), "-|>", stroke: none),
  ),
  caption: [Modelo de ramificação: em backend e front, ramos curtos integram em `develop`, que promove a `master` por PR de release; em contrato, infraestrutura e documentação, ramos curtos integram diretamente em `master` (setas = criação de ramo, PR ou _merge_).],
)

#figure(
  table(
    columns: (auto, auto, 1fr),
    fill: head-fill, align: left,
    table.header[*Ramo*][*Modelo / repositórios*][*Regras*],
    [`feat/*`, `fix/*`, `docs/*`, `chore/*`, `ci/*`, `test/*`], [Backend e front: `develop` → `develop`. Contrato, infraestrutura e docs: `master` → `master`.], [Ramo curto (até dois dias úteis), com o requisito ou assunto no nome (por exemplo `feat/contratos-aprovacao`). Integração por _pull request_ com _squash merge_, verificações obrigatórias e revisão (um revisor que não seja o autor; 0 revisores enquanto houver um único autor humano com escrita, exceção registrada no CONTRIBUTING da organização).],
    [`hotfix/*`], [Backend e front: `develop` → `develop`, promovido em seguida por PR de release. Contrato e infraestrutura: `master` → `master`.], [Correção urgente de versão entregue; entra por `develop` nos repositórios com Git Flow adaptado para respeitar "somente `develop` para `master`" (PD07).],
    [`develop`], [Somente `gcc188-backend` e `gcc188-front`.], [Ramo de integração e ramo padrão; recebe PRs de ramos curtos e o PR de retorno `master` → `develop`; sempre compila e passa nos testes.],
    [`master` (backend e front)], [Git Flow adaptado.], [Ramo estável; recebe apenas PR de `develop` ou o PR de release do Release Please, por _merge commit_. A tag `vX.Y.Z` é criada pelo fluxo de release.],
    [`master` (contrato e infraestrutura)], [_Trunk-based_ protegido.], [Único ramo de longa vida; recebe PRs de ramos curtos por _squash merge_. O Release Please gera versão, _changelog_ e _tag_ `vX.Y.Z`; no contrato, `oasdiff` verifica compatibilidade.],
    [`master` (documentação)], [_Trunk-based_ com baselines manuais.], [Recebe PRs de `docs/*`, `ci/*` e `chore/*` por _squash merge_; baselines `vX.Y.Z` são manuais e documentadas, sem Release Please.],
  ),
  caption: [Convenções de ramificação por repositório.],
)

*Mensagens de _commit_* seguem o padrão _Conventional Commits_ (CONVENTIONAL COMMITS, [s. d.]): `tipo(escopo): descrição (ID-do-requisito)`, por exemplo `feat(contratos): aprovar contrato e gerar pagamentos (RF-CTR-04)` ou `fix(proxy): corrigir CSP (RNF-19)`. Tipos: `feat`, `fix`, `docs`, `test`, `refactor`, `chore`, `ci` e `build`. O escopo indica o módulo ou área alterada (`auth`, `usuarios`, `cooperados`, `clientes`, `contratos`, `pagamentos`, `despesas`, `relatorios`, `proxy`, `front`, `backend`, `docs`, entre outros válidos no `commitlint.config.*` de cada repositório). O `lefthook` valida a mensagem com commitlint, e cada repositório mantém o título do PR e os commits no mesmo padrão.

*Definição de pronto* de um requisito: implementado no repositório de produto correspondente, com teste automatizado das regras de negócio associadas (meta de cobertura do RNF-11), contrato OpenAPI atualizado e pacote publicado quando a API mudar, migração de banco versionada quando o esquema mudar, documentação de requisitos/Design atualizada em `gcc188-docs` quando houver mudança de escopo ou decisão, e _pull request_ aprovado e mesclado no ramo de integração (`develop` em backend/front; `master` em contrato, infraestrutura e docs) com o CI verde. Em release, a definição inclui versão, tag `vX.Y.Z`, `CHANGELOG.md` e imagens publicadas (backend/front).

// ───────────────────────── 3. Levantamento ─────────────────────────
= Levantamento de requisitos

== Técnica e ciclo
A elicitação foi feita por *entrevista estruturada com perguntas fechadas de múltipla escolha*, aplicadas em rodadas. A técnica é adequada ao porte do projeto, pois reduz ambiguidade, acelera a decisão e produz registro direto das escolhas (SOMMERVILLE, 2018; WIEGERS; BEATTY, 2013). O ciclo clássico de engenharia de requisitos (elicitação, análise, especificação e validação) foi percorrido em quatro rodadas iniciais: (1) núcleo do modelo, atores e taxa; (2) fluxo do dinheiro, despesas e ciclo do contrato; (3) cliente, pagamento/repasse e processo; (4) interface web e requisitos de qualidade. Uma quinta rodada, com 42 perguntas de múltipla escolha complementadas pelas decisões D38–D42, consolidou as decisões de arquitetura e design aprovadas e incorporadas a este documento e ao Design de Software.

#figure(
  dg(
    spacing: (0.55cm, 0.6cm),
    node((0,0), [*Elicitação*\ questionários de\ múltipla escolha], name: <e>, width: 2.9cm),
    node((1,0), [*Análise*\ conflitos, lacunas,\ viabilidade], name: <a>, width: 2.9cm),
    node((2,0), [*Especificação*\ este documento\ (RF, RNF, RN)], name: <s>, width: 2.9cm),
    node((3,0), [*Validação*\ revisão com o\ stakeholder], name: <v>, width: 2.9cm),
    edge(<e>, <a>, "-|>"), edge(<a>, <s>, "-|>"), edge(<s>, <v>, "-|>"),
    edge(<v>, (3,1), (0,1), <e>, "--|>", label: [novas rodadas / ajustes], label-side: right),
  ),
  caption: [Ciclo de engenharia de requisitos aplicado.],
)

== Partes interessadas
#figure(
  table(
    columns: (auto, 1fr, 1fr),
    fill: head-fill, align: left,
    table.header[*Papel*][*Interesse*][*Capacidade no sistema*],
    [Administrador], [Governança: cadastros, aprovação de contratos, visão geral.], [Gerencia usuários, Cooperados e Clientes; aprova, encerra e cancela contratos; vê tudo.],
    [Financeiro], [Cobrança, baixa, repasse, despesas e saldo.], [Registra baixas e repasses; lança despesas da cooperativa; emite relatórios.],
    [Motorista (Cooperado)], [Seus contratos, o que receber e suas despesas.], [Elabora e submete contratos; registra suas despesas; consulta apenas seus dados.],
    [Cliente], [Acompanhar o que contratou e pagou.], [Consulta (somente leitura) seus contratos e pagamentos.],
    [Equipe de desenvolvimento / docente], [Atender à restrição acadêmica e avaliar.], [Não é ator do sistema.],
  ),
  caption: [Partes interessadas e atores.],
)

== Rastreabilidade das decisões
#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    fill: head-fill, align: left,
    table.header[*Rod.*][*Pergunta*][*Decisão do stakeholder*][*Efeito na especificação*],
    [1], [Tabelas do CRUD principal.], [Cooperado, Contrato, Pagamento, Despesa e controle de usuário/acesso.], [Sete tabelas no DER: seis de domínio (inclui Cliente, por decisão da rodada 3) e a tabela técnica `refresh_token`.],
    [1], [Perfis de usuário.], [Administrador, Motorista, Financeiro e Cliente (consulta).], [Quatro papéis RBAC; matriz de permissões (@sec-perm).],
    [1], [Cobrança da taxa.], [Configurável: percentual ou fixo, por contrato.], [Campos `taxa_tipo` e `taxa_valor` no contrato; RN02 e RN03.],
    [2], [Fluxo do dinheiro.], [Cliente paga à cooperativa, que repassa o líquido ao Cooperado.], [Pagamento com baixa e repasse; RN04 e RN07.],
    [2], [Origem das despesas.], [Ambas, distinguidas por tipo/origem.], [Campo `origem` em Despesa; RN08.],
    [2], [Ciclo do contrato.], [Rascunho → pendente de aprovação → ativo → encerrado/cancelado.], [Máquina de estados do contrato; RN12.],
    [3], [Representação do cliente.], [Tabela própria (nome, documento, contato) vinculada a um usuário e aos contratos.], [Entidade Cliente 1:1 com Usuário; RN14.],
    [3], [Pagamentos e repasses.], [Pagamento único ou mensal programado; baixa manual; sem integração de pagamento.], [Modalidade ÚNICO/MENSAL; parcelas geradas na aprovação; RN05.],
    [3], [Processo de desenvolvimento.], [Cascata com fases bem definidas e Git Flow.], [@sec-processo.],
    [4], [Interface web.], [Necessária; faz parte do escopo do projeto.], [Requisitos RF-WEB-01 a 11 e RNF revisados (seção 7); premissas P6 a P8.],
    [5], [Arquitetura e design (42 perguntas).], [Quatro repositórios, sessão em _cookies_ com _refresh token_ e CSRF, PostgreSQL 18, modelo físico e RNF revisados, D38–D42.], [Design de Software; seções 2–3 e 5–12 desta especificação.],
  ),
  caption: [Decisões registradas nas rodadas de elicitação.],
)

*Premissas adotadas pela equipe* (ver também a seção de riscos): (P1) Cooperados e Clientes são cadastrados pelo administrador juntamente com seu usuário de acesso, sempre com senha temporária e troca obrigatória no primeiro acesso; (P2) a taxa (percentual ou fixa) incide por pagamento (parcela); (P3) despesas do Cooperado não abatem o repasse; (P4) autenticação por sessão em _cookies_ `HttpOnly` (token de acesso de 15 min e _refresh token_ rotativo de 7 dias) com proteção CSRF e autorização por papel (RBAC) e escopo de dados; (P5) a situação "em atraso" é derivada da data de vencimento comparada com "hoje" no fuso `America/Sao_Paulo`, não armazenada; (P6) a interface web é uma aplicação de página única (SPA), mantida no repositório próprio `gcc188-front`, servida na mesma origem da API atrás de um proxy reverso e que acessa dados exclusivamente pela API; (P7) há um só _front-end_, cujos menus e telas se adaptam ao papel do usuário; (P8) o uso é em navegador (computador e celular), sem aplicativo nativo.

// ───────────────────────── 4. Visão geral e casos de uso ─────────────────────────
= Visão geral e casos de uso

== Contexto do sistema
O sistema é formado pela *interface web*, executada no navegador, e pela *API REST*, que persiste os dados em um banco relacional. A interface é o único cliente previsto da API e não acessa o banco diretamente; ferramentas de teste podem consumir a API do mesmo modo. Não há integrações externas.

#figure(
  dg(
    spacing: (1.7cm, 0.35cm),
    node((0,0), [«ator»\ *Administrador*], name: <adm>),
    node((0,1), [«ator»\ *Financeiro*], name: <fin>),
    node((0,2), [«ator»\ *Motorista*], name: <mot>),
    node((0,3), [«ator»\ *Cliente*], name: <cli>),
    node((1,1.5), [*Interface web*\ SPA no navegador\ telas por perfil], name: <web>, width: 2.6cm, inset: 8pt, stroke: 1.1pt),
    node((2,1.5), [*API REST*\ autenticação · cadastros\ contratos · pagamentos\ despesas · relatórios], name: <api>, width: 3.4cm, inset: 8pt, stroke: 1.1pt),
    node((3,1.5), [*Banco de dados*\ relacional (SQL)], name: <bd>, shape: fletcher.shapes.cylinder, width: 2.3cm),
    edge(<adm>, <web>, "<|-|>"), edge(<fin>, <web>, "<|-|>"),
    edge(<mot>, <web>, "<|-|>"), edge(<cli>, <web>, "<|-|>"),
    edge(<web>, <api>, "<|-|>", label: [HTTP/JSON], label-side: left),
    edge(<api>, <bd>, "<|-|>", label: [SQL], label-side: left),
  ),
  caption: [Diagrama de contexto.],
)

== Casos de uso
Os casos de uso estão agrupados em três módulos. Todos os perfis são especializações de _Usuário_ autenticado (herdam UC01 e UC05). Todos os casos de uso são realizados por meio da interface web.

Cada módulo é seguido de um quadro de detalhamento que indica, para cada caso de uso, a tela ou o caso de uso de *origem*, a *ação* do usuário, o *resultado* e o *destino* para onde a interface o conduz. As telas citadas correspondem às do mapa de navegação (@sec-navegacao). Salvo indicação em contrário, o usuário só alcança o caso de uso se autenticado (UC01) e se o seu papel o permitir (@sec-perm); toda falha de validação ou de regra de negócio mantém o usuário na mesma tela, com a mensagem junto ao campo (RF-WEB-04).

#let actor(pos, name, label) = node(pos, [«ator»\ *#label*], name: name)
#let uc(pos, name, label) = node(pos, text(size: 7.5pt, label), name: name, shape: fletcher.shapes.pill, inset: 6pt, fill: white, width: 4.6cm)
#let bound(names) = node(enclose: names, stroke: 0.7pt + luma(90), inset: 10pt, snap: false, fill: luma(250))
#let sysname = node((1,-1), box(inset: (bottom: 14pt), text(size: 7.5pt, weight: "bold")[Sistema: API da Cooperativa]), stroke: none, inset: 0pt)
#let uspacing = (2.2cm, 0.28cm)

// Quadro de detalhamento de casos de uso: um UC por bloco, uma linha por ação (origem → ação → resultado → destino).
#let uc-quadro(legenda, ucs) = figure(
  kind: table,
  {
    set text(size: 7.5pt)
    table(
      columns: (auto, auto, 1fr, 1fr, 1.2fr, 1fr, 1fr),
      fill: head-fill, align: left, inset: 3.5pt,
      table.header[*UC*][*Ator(es)*][*Pré-condição*][*Origem*][*Ação do usuário*][*Resultado*][*Destino*],
      ..ucs.map(u => {
        let n = u.acoes.len()
        let cells = ()
        for (i, a) in u.acoes.enumerate() {
          if i == 0 {
            cells.push(table.cell(rowspan: n)[#raw(u.id) \ #u.nome])
            cells.push(table.cell(rowspan: n)[#u.ator])
            cells.push(table.cell(rowspan: n)[#u.pre])
          }
          cells.push(a.at(0))
          cells.push(a.at(1))
          cells.push(a.at(2))
          cells.push(a.at(3))
        }
        cells
      }).flatten(),
    )
  },
  caption: legenda,
)

#block(sticky: true)[#set par(first-line-indent: 0pt)
*Módulo A — acesso e cadastros* (inclui o CRUD de uma tabela: Usuário).]
#figure(
  dg(
    spacing: uspacing,
    actor((0,0.5), <u>, [Usuário]),
    actor((2,3), <a>, [Administrador]),
    uc((1,0), <u1>, [UC01 Autenticar-se]),
    uc((1,1), <u2>, [UC05 Alterar própria senha]),
    uc((1,2), <u3>, [UC02 Gerenciar usuários]),
    uc((1,3), <u4>, [UC03 Gerenciar Cooperados]),
    uc((1,4), <u5>, [UC04 Gerenciar Clientes]),
    bound((<u1>, <u2>, <u3>, <u4>, <u5>)), sysname,
    edge(<u>, <u1>, "-"), edge(<u>, <u2>, "-"),
    edge(<a>, <u3>, "-"), edge(<a>, <u4>, "-"), edge(<a>, <u5>, "-"),
  ),
  caption: [Casos de uso do módulo de acesso e cadastros.],
)

#uc-quadro([Detalhamento dos casos de uso do módulo de acesso e cadastros.], (
  (id: "UC01", nome: [Autenticar-se], ator: [Todos],
   pre: [Possuir usuário ativo e não bloqueado.],
   acoes: (
     ([Acesso inicial ao sistema; renovação automática da sessão após 401 ou redirecionamento ao _login_ se falhar (RF-WEB-01).], [Informa e-mail e senha e envia o formulário de _login_.], [Sessão iniciada com _cookies_ `HttpOnly` e `XSRF-TOKEN` (RF-AUT-01); se `deve_trocar_senha`, vai a UC05.], [Painel inicial, a partir do qual se acessa cada módulo conforme o papel.]),
     ([Tela de _login_.], [Informa credenciais inválidas.], [Acesso negado com mensagem genérica; após 5 falhas a conta fica bloqueada por 15 min (RF-AUT-01).], [Permanece em UC01.]),
     ([Menu do usuário, em qualquer tela.], [Aciona "Sair".], [Sessão encerrada e _refresh token_ revogado (RF-AUT-05).], [Tela de _login_.]),
   )),
  (id: "UC05", nome: [Alterar própria senha], ator: [Todos],
   pre: [Estar autenticado; no primeiro acesso ou após redefinição pelo administrador, a troca é obrigatória (CA-15, RF-AUT-09).],
   acoes: (
     ([Menu do usuário, em qualquer tela (ou tela exclusiva de troca no primeiro acesso).], [Informa a senha atual e a nova senha e confirma.], [Senha atualizada, `deve_trocar_senha = false` e _refresh tokens_ revogados (RF-AUT-03).], [Tela em que estava (ou painel inicial).]),
     ([Formulário de alteração de senha.], [Informa senha atual incorreta.], [Alteração recusada, com mensagem.], [Permanece em UC05.]),
   )),
  (id: "UC02", nome: [Gerenciar usuários], ator: [ADM],
   pre: [Estar autenticado como administrador.],
   acoes: (
     ([Painel inicial → menu Usuários.], [Filtra por papel e situação, ordena ou pagina.], [Lista atualizada.], [Permanece na listagem de usuários.]),
     ([Listagem de usuários.], [Aciona "Novo usuário" ou "Editar" e salva o formulário.], [Usuário criado com `deve_trocar_senha = true` ou atualizado (RN14, RF-USR-01, RF-USR-03).], [Listagem de usuários.]),
     ([Listagem de usuários.], [Aciona "Inativar" ou "Reativar" e confirma.], [Situação do usuário alterada e _refresh tokens_ revogados na inativação (RN11, RF-USR-04).], [Listagem de usuários.]),
     ([Listagem de usuários.], [Aciona "Redefinir senha", informa a senha temporária e confirma.], [Senha temporária definida, `deve_trocar_senha = true` e _refresh tokens_ revogados (RF-AUT-07).], [Listagem de usuários.]),
   )),
  (id: "UC03", nome: [Gerenciar Cooperados], ator: [ADM],
   pre: [Estar autenticado como administrador.],
   acoes: (
     ([Painel inicial → menu Cooperados.], [Filtra por nome, matrícula ou situação.], [Lista atualizada.], [Permanece na listagem de Cooperados.]),
     ([Listagem de Cooperados.], [Aciona "Novo Cooperado" ou "Editar" e salva o formulário.], [Cooperado e usuário MOTORISTA criados na mesma transação, ou dados atualizados (RF-COO-01, RF-COO-03).], [Listagem de Cooperados.]),
     ([Listagem de Cooperados.], [Aciona "Inativar" e confirma.], [Cooperado inativo, impedido de novos contratos (RN13).], [Listagem de Cooperados.]),
   )),
  (id: "UC04", nome: [Gerenciar Clientes], ator: [ADM],
   pre: [Estar autenticado como administrador.],
   acoes: (
     ([Painel inicial → menu Clientes.], [Filtra por nome, documento ou situação.], [Lista atualizada.], [Permanece na listagem de clientes.]),
     ([Listagem de clientes.], [Aciona "Novo cliente" ou "Editar" e salva o formulário.], [Cliente e usuário CLIENTE criados na mesma transação, ou dados atualizados (RF-CLI-01, RF-CLI-03).], [Listagem de clientes.]),
     ([Listagem de clientes.], [Aciona "Inativar" e confirma.], [Cliente inativo, impedido de novos contratos (RN13).], [Listagem de clientes.]),
   )),
))

#block(sticky: true)[#set par(first-line-indent: 0pt)
*Módulo B — contratos* (CRUD relacionando Contrato, Cooperado, Cliente e Pagamento).]
#figure(
  dg(
    spacing: uspacing,
    actor((0,1), <m>, [Motorista]),
    actor((0,3), <c>, [Cliente]),
    actor((2,3), <a>, [Administrador]),
    uc((1,0), <b1>, [UC06 Elaborar contrato (rascunho)]),
    uc((1,1), <b2>, [UC07 Submeter à aprovação]),
    uc((1,2), <b5>, [UC10 Consultar contratos]),
    uc((1,3), <b4>, [UC09 Encerrar ou cancelar contrato]),
    uc((1,4), <b3>, [UC08 Aprovar ou reprovar contrato]),
    uc((1,5), <b6>, [UC11 Gerar pagamentos programados]),
    bound((<b1>, <b2>, <b3>, <b4>, <b5>, <b6>)), sysname,
    edge(<m>, <b1>, "-"), edge(<m>, <b2>, "-"), edge(<m>, <b5>, "-"),
    edge(<c>, <b5>, "-"),
    edge(<a>, <b1>, "-"), edge(<a>, <b3>, "-"), edge(<a>, <b4>, "-"),
    edge(<b3>, <b6>, "--|>", label: [«include»], label-side: right),
  ),
  caption: [Casos de uso do módulo de contratos. O administrador também atua em UC06 e UC07.],
)

#uc-quadro([Detalhamento dos casos de uso do módulo de contratos.], (
  (id: "UC10", nome: [Consultar contratos], ator: [MOT, CLI, ADM, FIN],
   pre: [Estar autenticado; vê apenas os contratos do próprio escopo (RN10).],
   acoes: (
     ([Painel inicial (indicadores) ou menu Contratos.], [Filtra por situação, Cooperado, Cliente ou período.], [Lista atualizada.], [Permanece na listagem de contratos.]),
     ([Listagem de contratos.], [Seleciona um contrato.], [Detalhe com Cooperado, Cliente e cronograma de pagamentos.], [Detalhe do contrato, que oferece UC06, UC07, UC08, UC09 ou UC14 conforme a situação do contrato e o papel.]),
   )),
  (id: "UC06", nome: [Elaborar contrato (rascunho)], ator: [MOT, ADM],
   pre: [Cooperado e Cliente ativos (RN13).],
   acoes: (
     ([Listagem de contratos.], [Aciona "Novo contrato", preenche o formulário e salva.], [Contrato criado em RASCUNHO (RN01 a RN03).], [Detalhe do contrato (UC10), onde se pode submeter (UC07).]),
     ([Detalhe de contrato em RASCUNHO.], [Aciona "Editar", altera os dados e salva.], [Contrato atualizado.], [Detalhe do contrato.]),
     ([Detalhe de contrato em RASCUNHO.], [Aciona "Excluir" e confirma (RF-CTR-10).], [Contrato excluído (RN11).], [Listagem de contratos.]),
   )),
  (id: "UC07", nome: [Submeter à aprovação], ator: [MOT, ADM],
   pre: [Contrato em RASCUNHO com dados completos.],
   acoes: (
     ([Detalhe do contrato (UC10).], [Aciona "Submeter".], [Situação PENDENTE\_APROVACAO; contrato deixa de ser editável (RN12).], [Detalhe do contrato; fica à espera de UC08.]),
     ([Detalhe do contrato.], [Aciona "Submeter" com dados incompletos.], [Submissão recusada (422), com os campos indicados.], [Permanece no detalhe, ou no formulário para correção (UC06).]),
   )),
  (id: "UC08", nome: [Aprovar ou reprovar contrato], ator: [ADM],
   pre: [Contrato PENDENTE\_APROVACAO; o administrador não pode ser o autor do contrato (RN12).],
   acoes: (
     ([Detalhe do contrato (UC10), ou painel inicial (indicador de pendentes).], [Aciona "Aprovar" e confirma.], [Situação ATIVO, com aprovador e instante registrados (RN15); UC11 é executado na mesma transação.], [Detalhe do contrato, agora com o cronograma de pagamentos.]),
     ([Detalhe do contrato.], [Aciona "Reprovar" e informa o motivo.], [Contrato volta a RASCUNHO, com o motivo registrado.], [Detalhe do contrato; o elaborador retorna a UC06 e depois a UC07.]),
   )),
  (id: "UC09", nome: [Encerrar ou cancelar contrato], ator: [ADM],
   pre: [Encerrar: contrato ATIVO sem pagamento PREVISTO ou PAGO sem repasse. Cancelar: contrato em estado não final (RN06, RN12).],
   acoes: (
     ([Detalhe do contrato (UC10).], [Aciona "Encerrar" e confirma (RF-WEB-10).], [Situação ENCERRADO.], [Detalhe do contrato, sem ações de transição.]),
     ([Detalhe do contrato (UC10).], [Aciona "Cancelar" e confirma.], [Situação CANCELADO; pagamentos PREVISTO passam a CANCELADO e os já pagos ou repassados são preservados.], [Detalhe do contrato, sem ações de transição.]),
     ([Detalhe do contrato.], [Aciona "Encerrar" com pendência financeira.], [Encerramento recusado (409).], [Permanece no detalhe; o financeiro regulariza em UC12 ou UC13.]),
   )),
  (id: "UC11", nome: [Gerar pagamentos programados], ator: [Sistema (incluído em UC08)],
   pre: [Aprovação do contrato em andamento.],
   acoes: (
     ([UC08, ao aprovar.], [Nenhuma; é executado automaticamente.], [Pagamentos PREVISTO criados com bruto, taxa e líquido congelados, na mesma transação da aprovação (RN03, RN05).], [Cronograma exibido no detalhe do contrato; pagamentos disponíveis em UC14.]),
   )),
))

#block(sticky: true)[#set par(first-line-indent: 0pt)
*Módulo C — financeiro* (pagamentos, repasses, despesas e relatórios).]
#figure(
  dg(
    spacing: uspacing,
    actor((0,1), <c>, [Cliente]),
    actor((0,4), <m>, [Motorista]),
    actor((2,2), <f>, [Financeiro]),
    actor((2,4.5), <a>, [Administrador]),
    uc((1,0), <c1>, [UC12 Registrar baixa de pagamento]),
    uc((1,1), <c2>, [UC13 Registrar repasse ao Cooperado]),
    uc((1,2), <c3>, [UC14 Consultar pagamentos]),
    uc((1,3), <c4>, [UC15 Registrar despesa]),
    uc((1,4), <c5>, [UC16 Consultar despesas]),
    uc((1,5), <c6>, [UC17 Emitir relatórios financeiros]),
    bound((<c1>, <c2>, <c3>, <c4>, <c5>, <c6>)), sysname,
    edge(<f>, <c1>, "-"), edge(<f>, <c2>, "-"), edge(<f>, <c3>, "-"), edge(<f>, <c4>, "-"),
    edge(<f>, <c5>, "-"), edge(<f>, <c6>, "-"),
    edge(<a>, <c3>, "-"), edge(<a>, <c4>, "-"), edge(<a>, <c5>, "-"), edge(<a>, <c6>, "-"),
    edge(<m>, <c3>, "-"), edge(<m>, <c4>, "-"), edge(<m>, <c5>, "-"), edge(<m>, <c6>, "-"),
    edge(<c>, <c3>, "-"),
  ),
  caption: [Casos de uso do módulo financeiro. O motorista só enxerga e lança dados próprios (RN10).],
)

#uc-quadro([Detalhamento dos casos de uso do módulo financeiro.], (
  (id: "UC14", nome: [Consultar pagamentos], ator: [FIN, ADM, MOT, CLI],
   pre: [Estar autenticado; vê apenas os pagamentos do próprio escopo (RN10).],
   acoes: (
     ([Painel inicial, menu Pagamentos ou detalhe do contrato (UC10).], [Filtra por contrato, situação, vencimento ou "em atraso".], [Lista atualizada, com os atrasos destacados.], [Permanece na listagem de pagamentos.]),
     ([Listagem de pagamentos.], [Escolhe um pagamento PREVISTO ou PAGO (somente FIN).], [Ação de baixa ou de repasse habilitada.], [UC12 ou UC13.]),
     ([Listagem de pagamentos.], [Seleciona o contrato do pagamento.], [Detalhe do contrato.], [UC10.]),
   )),
  (id: "UC12", nome: [Registrar baixa de pagamento], ator: [FIN; ADM e FIN no estorno],
   pre: [Pagamento PREVISTO de contrato ATIVO (RN06).],
   acoes: (
     ([Listagem de pagamentos (UC14).], [Aciona "Registrar baixa", informa data de recebimento e observação e confirma.], [Pagamento PAGO, com responsável e instante registrados (RN15).], [Listagem de pagamentos; o pagamento fica apto ao repasse (UC13).]),
     ([Listagem de pagamentos (UC14).], [Aciona "Estornar baixa" em pagamento PAGO ainda não repassado, informa a justificativa e confirma (RF-PAG-04).], [Pagamento volta a PREVISTO.], [Listagem de pagamentos.]),
   )),
  (id: "UC13", nome: [Registrar repasse ao Cooperado], ator: [FIN],
   pre: [Pagamento PAGO (RN07).],
   acoes: (
     ([Listagem de pagamentos (UC14).], [Aciona "Registrar repasse", informa a data e confirma.], [Pagamento REPASSADO, com o valor líquido registrado, o responsável e o instante (RN07, RN15).], [Listagem de pagamentos.]),
     ([Listagem de pagamentos (UC14).], [Aciona "Registrar repasse" em pagamento PREVISTO.], [Repasse recusado (409).], [Permanece na listagem; antes é preciso UC12.]),
   )),
  (id: "UC16", nome: [Consultar despesas], ator: [ADM, FIN, MOT],
   pre: [Estar autenticado; o motorista vê apenas as próprias (RN10).],
   acoes: (
     ([Painel inicial ou menu Despesas.], [Filtra por origem, categoria, Cooperado ou período; consulta os totais por categoria (RF-DSP-05).], [Lista e totais atualizados.], [Permanece na listagem de despesas.]),
     ([Listagem de despesas.], [Aciona "Nova despesa" ou "Editar".], [Formulário de despesa aberto.], [UC15.]),
     ([Listagem de despesas.], [Aciona "Excluir" e confirma.], [Despesa excluída.], [Listagem de despesas.]),
   )),
  (id: "UC15", nome: [Registrar despesa], ator: [FIN, ADM, MOT],
   pre: [Estar autenticado. O motorista só lança despesas de origem COOPERADO e próprias (RN08, RN10).],
   acoes: (
     ([Listagem de despesas (UC16).], [Preenche o formulário, cujos campos se adaptam à origem (COOPERATIVA ou COOPERADO), e salva.], [Despesa registrada, com o usuário responsável.], [Listagem de despesas (UC16).]),
     ([Formulário de despesa.], [Informa Cooperado em despesa de origem COOPERATIVA.], [Registro recusado (422).], [Permanece no formulário.]),
   )),
  (id: "UC17", nome: [Emitir relatórios financeiros], ator: [ADM, FIN, MOT],
   pre: [Estar autenticado. Extrato: ADM, FIN e MOT (o motorista, apenas o próprio). Resumo financeiro e inadimplência: ADM e FIN.],
   acoes: (
     ([Painel inicial → menu Relatórios.], [Escolhe o relatório (extrato do Cooperado, resumo financeiro ou inadimplência) e seleciona o período; na inadimplência, o período filtra a data de vencimento e o resultado é agrupado por Cliente e por Cooperado.], [Relatório exibido na tela.], [Permanece em UC17; a navegação pelo menu leva a outro módulo ou ao painel inicial.]),
   )),
))

// ───────────────────────── 5. Regras de negócio ─────────────────────────
= Regras de negócio <sec-rn>

#let rn(id, body) = (raw(id), body)
#figure(
  {
    set text(size: 9pt)
    table(
      columns: (auto, 1fr),
      fill: head-fill, align: left,
      table.header[*ID*][*Regra*],
      ..(
        rn("RN01", [Todo contrato vincula exatamente um Cliente e um Cooperado. A cooperativa não é parte do contrato; seu papel é controlar o fluxo financeiro e coletar a taxa.]),
        rn("RN02", [A taxa é definida por contrato: `taxa_tipo` ∈ {PERCENTUAL, FIXO}. PERCENTUAL exige `taxa_valor` maior que 0 e menor ou igual a 100; FIXO exige `taxa_valor` > 0 (valor em reais por pagamento). A taxa só pode ser alterada enquanto o contrato estiver em RASCUNHO.]),
        rn("RN03", [`valor_taxa` = `valor_bruto` × `taxa_valor` ÷ 100 (percentual) ou `taxa_valor` (fixo), arredondado a 2 casas com `RoundingMode.HALF_UP` (Δ11, D40); `valor_liquido` = `valor_bruto` − `valor_taxa`. A taxa nunca pode exceder o valor bruto. Os três valores são gravados no pagamento na aprovação e congelados.]),
        rn("RN04", [O Cliente paga à cooperativa. Cada pagamento tem dois eventos manuais e sequenciais: _baixa_ (recebimento do Cliente) e _repasse_ (transferência do líquido ao Cooperado).]),
        rn("RN05", [A modalidade do contrato é ÚNICO (1 pagamento, vencimento em `data_inicio`) ou MENSAL (N parcelas mensais, N ≥ 2, com `dia_vencimento` entre 1 e 28, a primeira na primeira ocorrência do dia em ou após `data_inicio`). Os pagamentos são gerados na aprovação, e a soma dos brutos é igual ao `valor_total` (resíduo de arredondamento na última parcela).]),
        rn("RN06", [Só contratos ATIVOS aceitam baixa. O encerramento exige que nenhum pagamento esteja PREVISTO ou PAGO sem repasse. O cancelamento muda para CANCELADO os pagamentos PREVISTO; pagamentos já PAGO ou REPASSADO são preservados. A situação "em atraso" é derivada — pagamento PREVISTO com `data_vencimento` anterior à data corrente no fuso `America/Sao_Paulo`, obtida de um `Clock` injetado (P5, Δ11) — e não é armazenada.]),
        rn("RN07", [O repasse só é permitido sobre pagamento PAGO. Ao repassar, o valor transferido é o `valor_liquido` registrado.]),
        rn("RN08", [Toda despesa tem `origem`: COOPERATIVA (sem Cooperado e sem Contrato) ou COOPERADO (Cooperado obrigatório; Contrato opcional, e, se informado, deve pertencer ao Cooperado). Valor > 0; categoria pertence a um conjunto fixo (combustível, pedágio, manutenção, administrativa, tributos, outros).]),
        rn("RN09", [Despesas de Cooperado são informativas: não reduzem o valor repassado.]),
        rn("RN10", [Escopo de dados: o motorista acessa apenas seus contratos, pagamentos e despesas; o cliente acessa apenas seus contratos e pagamentos (leitura); o motorista também consulta os dados de identificação dos Clientes (id, nome e documento) para elaborar contratos; administrador e financeiro acessam todos os dados conforme @sec-perm. Recurso fora do escopo responde 404.]),
        rn("RN11", [Não há exclusão física de registros referenciados. Usuários, Cooperados e Clientes são inativados; contratos só são excluídos em RASCUNHO; pagamentos nunca são excluídos.]),
        rn("RN12", [Ciclo do contrato: RASCUNHO → PENDENTE_APROVACAO → ATIVO → ENCERRADO; CANCELADO a partir de qualquer estado não final. Reprovar devolve a RASCUNHO com `motivo_reprovacao`. Somente RASCUNHO é editável. Somente o administrador aprova, reprova, encerra ou cancela. Quem elabora o contrato não aprova o próprio.]),
        rn("RN13", [Cooperado ou Cliente inativo não pode ser vinculado a novo contrato.]),
        rn("RN14", [Usuário de papel MOTORISTA está vinculado a exatamente um Cooperado e o de papel CLIENTE a exatamente um Cliente (relação 1:1); ADMINISTRADOR e FINANCEIRO não têm vínculo. E-mail é único.]),
        rn("RN15", [Aprovação, baixa e repasse registram o usuário responsável e o instante da ação.]),
      ).flatten(),
    )
  },
  caption: [Regras de negócio.],
)

// ───────────────────────── 6. Requisitos funcionais ─────────────────────────
= Requisitos funcionais
Prioridade: *E* = essencial, *I* = importante, *D* = desejável (escala em três níveis derivada de MoSCoW). Atores: ADM = administrador, FIN = financeiro, MOT = motorista, CLI = cliente.

== Autenticação e acesso
#reqs(
  rf("RF-AUT-01", [Autenticar por e-mail e senha, emitindo _cookies_ `HttpOnly`, `Secure` e `SameSite=Strict` com _token_ de acesso JWT (15 min), _refresh token_ rotativo (7 dias) e `XSRF-TOKEN`; responder com mensagem genérica a credenciais inválidas e bloquear a conta por 15 min após 5 falhas consecutivas.], "E", "Público", "RNF-01, RNF-02, RNF-19"),
  rf("RF-AUT-02", [Autorizar cada requisição conforme o papel e a propriedade do recurso (@sec-perm), respondendo 401 sem autenticação, 403 para papel sem permissão e 404 para recurso fora do escopo.], "E", "Todos", "RN10"),
  rf("RF-AUT-03", [Permitir que o usuário altere a própria senha informando a senha atual, validando a política de senha e revogando os _refresh tokens_ do usuário ao concluir.], "I", "Todos", "RNF-01"),
  rf("RF-AUT-04", [Renovar a sessão via `POST /auth/refresh` com rotação do _refresh token_ (marcar o usado e emitir outro da mesma família); reuso de _token_ já utilizado revoga toda a família e responde 401 (CA-12).], "E", "Público", "CA-12"),
  rf("RF-AUT-05", [Encerrar a sessão via `POST /auth/logout`, revogando os _refresh tokens_ do usuário e limpando os _cookies_.], "E", "Todos", "—"),
  rf("RF-AUT-06", [Consultar a sessão atual via `GET /auth/me`, devolvendo usuário, papel, vínculo e o indicador `deve_trocar_senha`.], "E", "Todos", "RN14"),
  rf("RF-AUT-07", [Redefinir a senha de um usuário pelo administrador via `POST /usuarios/{id}/redefinicao-senha`, definindo senha temporária, `deve_trocar_senha = true` e revogando os _refresh tokens_.], "E", "ADM", "RN14"),
  rf("RF-AUT-08", [Exigir o cabeçalho `X-XSRF-TOKEN` igual ao _cookie_ `XSRF-TOKEN` em `POST`, `PUT`, `PATCH` e `DELETE` autenticados (exceto login e refresh), respondendo 403 sem ele (CA-11).], "E", "Todos", "RNF-19"),
  rf("RF-AUT-09", [Impedir o acesso às demais operações enquanto `deve_trocar_senha` for verdadeiro, permitindo apenas troca de senha, logout e consulta da sessão; após a troca, liberar o acesso (CA-15).], "E", "Todos", "CA-15"),
)

== Usuários — _CRUD de uma tabela_
#reqs(
  rf("RF-USR-01", [Criar usuário (nome, e-mail único, senha, papel), com papéis ADMINISTRADOR ou FINANCEIRO; usuários MOTORISTA e CLIENTE são criados nos cadastros próprios. O usuário nasce com `deve_trocar_senha = true`.], "E", "ADM", "RN14"),
  rf("RF-USR-02", [Listar e consultar usuários, com filtro por papel e situação, paginados.], "E", "ADM", "—"),
  rf("RF-USR-03", [Atualizar dados e papel de um usuário, respeitando a RN14 e a concorrência otimista (`versao`).], "E", "ADM", "RN14"),
  rf("RF-USR-04", [Inativar e reativar usuário (exclusão lógica), revogando os _refresh tokens_ na inativação; não há exclusão física pela API.], "E", "ADM", "RN11"),
)

== Cooperados e Clientes
#reqs(
  rf("RF-COO-01", [Cadastrar Cooperado (matrícula, nome, CPF, telefone, data de ingresso) junto com seu usuário MOTORISTA, em uma única transação.], "E", "ADM", "RN14"),
  rf("RF-COO-02", [Listar Cooperados por nome, matrícula e situação (ADM, FIN) e consultar Cooperado por identificador (ao motorista, apenas o próprio).], "E", "ADM, FIN, MOT", "RN10"),
  rf("RF-COO-03", [Atualizar dados do Cooperado.], "E", "ADM", "—"),
  rf("RF-COO-04", [Inativar ou reativar Cooperado, bloqueando novos contratos quando inativo.], "E", "ADM", "RN11, RN13"),
  rf("RF-CLI-01", [Cadastrar Cliente (nome, CPF/CNPJ, telefone, e-mail) junto com seu usuário CLIENTE, em uma única transação.], "E", "ADM", "RN14"),
  rf("RF-CLI-02", [Listar Clientes por nome, documento e situação (ADM, FIN, MOT; ao motorista, apenas id, nome e documento) e consultar Cliente por identificador (o cliente, apenas o próprio).], "E", "ADM, FIN, MOT, CLI", "RN10"),
  rf("RF-CLI-03", [Atualizar dados do Cliente.], "E", "ADM", "—"),
  rf("RF-CLI-04", [Inativar ou reativar Cliente, bloqueando novos contratos quando inativo.], "E", "ADM", "RN11, RN13"),
)

== Contratos — _CRUD relacionado (Contrato, Cooperado, Cliente, Pagamento)_
#reqs(
  rf("RF-CTR-01", [Criar contrato em RASCUNHO informando Cooperado, Cliente, descrição do serviço, valor total, modalidade, parcelas, dia de vencimento, vigência e taxa (tipo e valor).], "E", "MOT, ADM", "RN01–03, RN05, RN13"),
  rf("RF-CTR-02", [Editar contrato em RASCUNHO.], "E", "MOT, ADM", "RN02, RN12"),
  rf("RF-CTR-03", [Submeter à aprovação (RASCUNHO → PENDENTE_APROVACAO), validando a completude dos dados.], "E", "MOT, ADM", "RN12"),
  rf("RF-CTR-04", [Aprovar contrato (→ ATIVO), gerar o cronograma de pagamentos na mesma transação e registrar o aprovador.], "E", "ADM", "RN03, RN05, RN12, RN15"),
  rf("RF-CTR-05", [Reprovar contrato com motivo (→ RASCUNHO).], "E", "ADM", "RN12"),
  rf("RF-CTR-06", [Encerrar contrato ATIVO (→ ENCERRADO).], "E", "ADM", "RN06"),
  rf("RF-CTR-07", [Cancelar contrato (→ CANCELADO), cancelando os pagamentos PREVISTO.], "E", "ADM", "RN06"),
  rf("RF-CTR-08", [Listar contratos com filtros (situação, Cooperado, Cliente, período), paginados e limitados ao escopo do papel.], "E", "Todos", "RN10"),
  rf("RF-CTR-09", [Detalhar contrato com dados do Cooperado, do Cliente e lista de pagamentos.], "E", "Todos", "RN10"),
  rf("RF-CTR-10", [Excluir contrato em RASCUNHO.], "I", "MOT, ADM", "RN11"),
)

== Pagamentos e repasses
#reqs(
  rf("RF-PAG-01", [Listar pagamentos com filtros (contrato, situação, vencimento, em atraso), limitados ao escopo do papel.], "E", "Todos", "RN10"),
  rf("RF-PAG-02", [Registrar baixa (PREVISTO → PAGO) com data de recebimento e observação.], "E", "FIN", "RN04, RN06, RN15"),
  rf("RF-PAG-03", [Registrar repasse ao Cooperado (PAGO → REPASSADO) com data.], "E", "FIN", "RN07, RN15"),
  rf("RF-PAG-04", [Estornar baixa ainda não repassada (PAGO → PREVISTO), com justificativa.], "D", "ADM, FIN", "RN15"),
  rf("RF-PAG-05", [Consultar pagamentos em atraso (vencimento anterior a hoje e situação PREVISTO).], "I", "ADM, FIN", "—"),
)

== Despesas — _CRUD relacionado (Despesa, Cooperado, Contrato, Usuário)_
#reqs(
  rf("RF-DSP-01", [Registrar despesa (origem, categoria, descrição, valor, data; Cooperado e Contrato quando aplicável). Financeiro e administrador lançam as da cooperativa; o motorista lança as próprias.], "E", "FIN, ADM, MOT", "RN08"),
  rf("RF-DSP-02", [Listar despesas com filtros (origem, categoria, Cooperado, período), limitadas ao escopo do papel.], "E", "ADM, FIN, MOT", "RN10"),
  rf("RF-DSP-03", [Atualizar despesa (o motorista, apenas as suas).], "E", "ADM, FIN, MOT", "RN08, RN10"),
  rf("RF-DSP-04", [Excluir despesa (o motorista, apenas as suas).], "I", "ADM, FIN, MOT", "RN10"),
  rf("RF-DSP-05", [Totalizar despesas por categoria e período.], "I", "ADM, FIN, MOT", "RN10"),
)

== Relatórios
#reqs(
  rf("RF-REL-01", [Extrato do Cooperado no período: pagamentos (bruto, taxa, líquido, situação do repasse) e despesas.], "I", "MOT, ADM, FIN", "RN09, RN10"),
  rf("RF-REL-02", [Resumo financeiro da cooperativa no período: taxas arrecadadas, valores a repassar e repassados, despesas da cooperativa e saldo.], "I", "ADM, FIN", "RN03, RN09"),
  rf("RF-REL-03", [Inadimplência no período por data de vencimento: pagamentos em atraso (situação `PREVISTO`, vencimento anterior a hoje e dentro de `data_inicio`–`data_fim`, inclusive), agrupados por Cliente e por Cooperado.], "D", "ADM, FIN", "—"),
  rf("RF-REL-04", [Indicadores do painel inicial conforme o papel: contratos pendentes de aprovação, pagamentos a receber, em atraso e a repassar, contratos ativos e próximos vencimentos.], "I", "Todos", "RN10"),
)

== Interface web <sec-web>
A interface é uma aplicação de página única que consome exclusivamente a API (P6) e reflete a matriz de permissões (@sec-perm). Os requisitos abaixo descrevem funções e comportamentos, e não a aparência.
#reqs(
  rf("RF-WEB-01", [Oferecer tela de _login_ e ação de _logout_; obter a sessão por `GET /auth/me`, redirecionar ao fluxo de troca de senha enquanto `deve_trocar_senha` for verdadeiro e, quando a API responder 401, tentar uma única renovação por `POST /auth/refresh` (compartilhada entre requisições pendentes), enviando `X-XSRF-TOKEN` nas escritas; se a renovação falhar, limpar a sessão e redirecionar ao _login_ (CA-10, CA-11, CA-15).], "E", "Todos", "RF-AUT-01, RF-AUT-04, RF-AUT-08, RF-AUT-09"),
  rf("RF-WEB-02", [Exibir menus, telas e botões apenas para as funções permitidas ao papel do usuário.], "E", "Todos", "RN10, RN12"),
  rf("RF-WEB-03", [Fornecer listagens de usuários, Cooperados, Clientes, contratos, pagamentos e despesas com paginação, filtros e ordenação.], "E", "Conforme papel", "RNF-08"),
  rf("RF-WEB-04", [Fornecer formulários de cadastro e edição com validação prévia no navegador e exibição, junto ao campo, dos erros devolvidos pela API.], "E", "ADM, FIN, MOT", "RN02–RN08, RNF-07"),
  rf("RF-WEB-05", [Exibir o detalhe do contrato (Cooperado, Cliente e cronograma de pagamentos) com as ações de transição disponíveis para a situação e o papel: submeter, aprovar, reprovar (com motivo), encerrar e cancelar.], "E", "Todos", "RN12"),
  rf("RF-WEB-06", [Permitir ao financeiro registrar baixa e repasse a partir da lista de pagamentos, destacando os pagamentos em atraso.], "E", "FIN", "RN04, RN07"),
  rf("RF-WEB-07", [Permitir lançar, editar e excluir despesas, com campos que se adaptam à origem (COOPERATIVA ou COOPERADO).], "E", "ADM, FIN, MOT", "RN08"),
  rf("RF-WEB-08", [Apresentar painel inicial com os indicadores de RF-REL-04 próprios do papel.], "I", "Todos", "RF-REL-04"),
  rf("RF-WEB-09", [Apresentar telas de extrato do Cooperado, resumo financeiro e inadimplência, com seleção de período; na inadimplência, o período filtra a data de vencimento.], "I", "MOT, ADM, FIN", "RF-REL-01 a 03"),
  rf("RF-WEB-10", [Pedir confirmação antes de ações irreversíveis (cancelar, excluir, estornar) e informar o resultado de cada operação.], "E", "Todos", "—"),
  rf("RF-WEB-11", [Apresentar ao cliente apenas consulta, sem controles de criação ou edição.], "E", "CLI", "RN10"),
)

// ───────────────────────── 7. RNF ─────────────────────────
= Requisitos não funcionais
#let rnf(id, cat, body, ver) = (raw(id), cat, body, ver)
#figure(
  {
    set text(size: 9pt)
    table(
      columns: (auto, auto, 1fr, auto),
      fill: head-fill, align: left,
      table.header[*ID*][*Categoria*][*Requisito*][*Verificação*],
      ..(
        rnf("RNF-01", [Segurança], [Senhas armazenadas com _hash_ adaptativo (`bcrypt`, custo 12, pelo `DelegatingPasswordEncoder`) e nunca retornadas pela API.], [Inspeção e teste]),
        rnf("RNF-02", [Segurança], [_Token_ de acesso com validade de 15 min; _refresh token_ de 7 dias, rotativo; HTTPS na implantação.], [Teste de integração]),
        rnf("RNF-03", [Segurança], [401 para requisição não autenticada; 403 para papel sem permissão; 404 para recurso fora do escopo (RNF-19 e CA-11 para CSRF).], [Teste de integração]),
        rnf("RNF-04", [Integridade], [Valores monetários em `NUMERIC(12,2)` (nunca ponto flutuante); chaves estrangeiras, unicidade e `CHECK` no banco.], [Inspeção do esquema]),
        rnf("RNF-05", [Integridade], [Operações compostas (aprovação e geração do cronograma, cadastro de Cooperado/Cliente com usuário, cancelamento) em transação atômica.], [Teste de integração]),
        rnf("RNF-06", [Padrão REST], [Recursos como substantivos no plural; verbos HTTP semânticos; _status_ 200, 201, 204, 400, 401, 403, 404, 409 e 422; JSON em UTF-8, conforme o estilo REST (FIELDING, 2000).], [Revisão do OpenAPI]),
        rnf("RNF-07", [Erros], [Corpo de erro padronizado conforme a RFC 9457 (NOTTINGHAM; WILDE; DALAL, 2023), em `application/problem+json`, com `campos_invalidos`, `codigo_regra` e `correlation_id`.], [Teste]),
        rnf("RNF-08", [Usabilidade da API], [Listagens paginadas no envelope `{ content, page, size, total_elements, total_pages }` (`page` inicia em 0, `size` padrão 20 e máximo 100) e ordenáveis apenas por campos declarados no contrato.], [Teste]),
        rnf("RNF-09", [Documentação], [Especificação OpenAPI 3.1 atualizada a cada entrega, com exemplos.], [Revisão]),
        rnf("RNF-10", [Desempenho], [No ambiente de referência (backend com 1 CPU e 1 GiB, PostgreSQL com 1 GiB, 10 usuários virtuais) e com massa de 1.000 contratos, 12.000 pagamentos e 5.000 despesas: listagens com p95 de até 800 ms; comandos (aprovar, baixa, repasse) com p95 de até 1 s; relatórios com p95 de até 2 s.], [k6, antes de cada _release_]),
        rnf("RNF-11", [Testabilidade], [No backend, cobertura de pelo menos 95% de instruções e linhas (limite do JaCoCo no `check`) e toda RN com teste. No front, pelo menos 95% de linhas, statements e funções e 90% de ramos em `src/shared/**` e `src/features/auth/**`, excluindo `schema.d.ts` e testes.], [JaCoCo e Vitest no CI]),
        rnf("RNF-12", [Manutenibilidade], [Pacotes por módulo com camadas internas (`web`, `service`, `persistence`); regras A1, A2, A3, A5 e A6 verificadas por ArchUnit (A4 não aplicada por associações JPA entre módulos).], [ArchUnit]),
        rnf("RNF-13", [Auditoria], [Tabelas de domínio com `criado_em` e `atualizado_em` (a tabela técnica `refresh_token` tem `criado_em`); baixa, repasse e aprovação gravam usuário e instante.], [Inspeção]),
        rnf("RNF-14", [Interoperabilidade], [Datas e instantes em ISO 8601 (instantes em UTC; vencimentos e vigência como data simples AAAA-MM-DD).], [Teste]),
        rnf("RNF-15", [Portabilidade], [O ambiente completo sobe com um comando a partir do repositório de infraestrutura, em máquina com Docker (ou Podman com provider Compose), sem instalar Java ou Node.], [Teste ponta a ponta]),
        rnf("RNF-16", [Compatibilidade], [Interface web funcional nas duas versões mais recentes de Chrome, Firefox, Edge e Safari.], [Teste manual]),
        rnf("RNF-17", [Usabilidade], [Interface utilizável em telas de 360 px de largura até computador (layout responsivo), com indicação de carregamento e de erro.], [Teste manual]),
        rnf("RNF-18", [Acessibilidade], [Formulários com rótulos associados, contraste adequado e uso completo por teclado (nível básico do WCAG 2.1 AA), sem violação grave do `axe` nas telas cobertas por teste; pontuação de acessibilidade do Lighthouse de pelo menos 90 (prevista para o M6).], [`vitest-axe`, Lighthouse CI]),
        rnf("RNF-19", [Segurança da interface], [_Cookies_ `HttpOnly`, `Secure` e `SameSite=Strict`; proteção CSRF por _double submit_; CSP; mesma origem, sem CORS habilitado; HTTPS na implantação.], [Teste e revisão]),
        rnf("RNF-20", [Desempenho percebido], [Lighthouse CI em predefinição de computador sobre o _build_ servido: LCP de até 2,5 s, pontuação de desempenho de pelo menos 80 e JavaScript inicial de até 350 kB compactado (previsão para o M6).], [Lighthouse CI]),
        rnf("RNF-21", [Localização], [Textos em português do Brasil; datas no formato dd/mm/aaaa e valores em reais na exibição (a API mantém ISO 8601 e decimais).], [Inspeção]),
        rnf("RNF-22", [Disponibilidade e recuperação], [RPO de 24 h e RTO de 4 h; _backup_ diário em repositório restic criptografado, com retenção de 7 diários, 4 semanais e 6 mensais; restauração testada (CA-13).], [`restore-check`]),
        rnf("RNF-23", [Observabilidade], [_Logs_ JSON com `correlation_id`; _probes_ de saúde; retenção operacional de 30 dias.], [Inspeção]),
        rnf("RNF-24", [Cadeia de suprimentos], [Nenhuma vulnerabilidade crítica ou alta sem exceção documentada em imagens e dependências; versões e imagens fixadas (exceção vigente registrada no Design: a varredura Trivy da imagem do backend é informativa e não bloqueante até o M6; a configuração da infraestrutura permanece bloqueante).], [Trivy, Dependabot]),
        rnf("RNF-25", [Privacidade (LGPD)], [Dados pessoais ausentes dos _logs_; _backups_ e cópias externas criptografados pelo restic. Em execução, a passphrase fica em um _secret_ no _host_ (`secrets/backup.passphrase`, montado em `/run/secrets/`), com acesso restrito, e nunca é armazenada junto dos repositórios. Uma cópia de recuperação é mantida fora do _host_.], [Revisão e teste]),
        rnf("RNF-26", [Reprodutibilidade], [Gradle _wrapper_, `package-lock.json` e etiquetas de imagem versionados.], [Inspeção]),
      ).flatten(),
    )
  },
  caption: [Requisitos não funcionais, com categorias de qualidade conforme a ISO/IEC 25010 (ISO/IEC, 2011).],
)

// ───────────────────────── 8. Restrições ─────────────────────────
= Restrições e atendimento ao escopo acadêmico

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    fill: head-fill, align: left,
    table.header[*Exigência da disciplina*][*Como é atendida*][*Requisitos*],
    [CRUD de uma tabela], [Módulo de Usuários, tabela independente (papel restrito por `CHECK`).], [RF-USR-01 a 04],
    [CRUD relacionando ao menos 3 tabelas], [Contratos: `contrato` + `cooperado` + `cliente` + `pagamento` (4 tabelas). Despesas: `despesa` + `cooperado` + `contrato` + `usuario` (4 tabelas).], [RF-CTR-01 a 10; RF-DSP-01 a 05],
    [Sem gestão de veículos], [Nenhuma entidade de veículo; dados do serviço ficam na descrição do contrato.], [@sec-rn (RN01)],
    [Sem integrações externas], [Baixa e repasse manuais.], [RF-PAG-02, RF-PAG-03],
    [Interface web], [Aplicação de página única que consome a API e exibe as funções por papel.], [RF-WEB-01 a 11; RNF-16 a 21],
  ),
  caption: [Mapeamento entre a restrição da disciplina e a especificação.],
)

// ───────────────────────── 9. Modelagem ─────────────────────────
= Modelagem e projeto preliminar

== Arquitetura em camadas <sec-arq>
O sistema tem duas partes: a interface web e a API em camadas, ambas independentes de linguagem ou _framework_. A interface é uma SPA servida na mesma origem da API (sem CORS habilitado), atrás de um proxy reverso, e comunica-se com a API somente por HTTP/JSON usando _cookies_ `HttpOnly` para sessão e o cabeçalho `X-XSRF-TOKEN` nas escritas. Na API, as regras de negócio (@sec-rn) residem exclusivamente na camada de serviço, o que as torna testáveis sem HTTP nem banco. O backend organiza-se em pacotes por módulo (`auth`, `usuarios`, `cooperados`, `clientes`, `contratos`, `pagamentos`, `despesas`, `relatorios`), cada um com camadas internas `web`, `service` e `persistence`; a comunicação entre módulos usa eventos de domínio síncronos e portas (D41).

#let layer(y, name, title, desc) = (
  node((0,y), [*#title*], name: name, width: 4.0cm),
  node((1,y), text(size: 7.5pt, align(left, desc)), stroke: none, width: 9.5cm, inset: 0pt),
)
#figure(
  dg(
    spacing: (0.5cm, 0.55cm),
    ..layer(0, <l0>, [Interface web], [SPA por perfil (telas, formulários e sessão); consome a API na mesma origem por HTTP/JSON, sem CORS]),
    ..layer(1, <l1>, [Segurança], [autenticação por _cookies_ `HttpOnly`, proteção CSRF, _refresh token_ rotativo, RBAC e escopo por propriedade do recurso]),
    ..layer(2, <l2>, [Controladores], [rotas REST por módulo, validação de entrada, DTOs, mapeamento de erros para RFC 9457]),
    ..layer(3, <l3>, [Serviços], [regras de negócio RN, máquina de estados, cálculo de taxa, transações e eventos de domínio]),
    ..layer(4, <l4>, [Repositórios], [consultas SQL, paginação, `Specification` de filtro e escopo e mapeamento objeto-relacional]),
    node((0,5), [*Banco de dados*], name: <l5>, shape: fletcher.shapes.cylinder, width: 4.0cm),
    node((1,5), text(size: 7.5pt, align(left)[esquema relacional (PostgreSQL 18) com restrições `CHECK`, `UNIQUE`, chaves estrangeiras e índices; migrações versionadas]), stroke: none, width: 9.5cm, inset: 0pt),
    edge(<l0>, <l1>, "-|>"), edge(<l1>, <l2>, "-|>"), edge(<l2>, <l3>, "-|>"),
    edge(<l3>, <l4>, "-|>"), edge(<l4>, <l5>, "<|-|>"),
  ),
  caption: [Arquitetura em camadas e fluxo de uma requisição. Aspectos transversais: auditoria (`criado_em`, usuário), _logs_ e configuração por ambiente.],
)

== Modelo de dados
O modelo segue a abordagem entidade-relacionamento e o mapeamento relacional descritos em Elmasri e Navathe (2018). O esquema é definido uma única vez abaixo e reutilizado no diagrama entidade-relacionamento e no dicionário de dados. O modelo físico adota PostgreSQL 18: seis tabelas de domínio e a tabela técnica `refresh_token` (Δ05); enumerações como `VARCHAR` com `CHECK`, instantes em `TIMESTAMPTZ` e valores monetários em `NUMERIC(12,2)` (Δ06); colunas `versao` (`BIGINT NOT NULL DEFAULT 0`) em `usuario`, `contrato`, `pagamento` e `despesa`; e `deve_trocar_senha`, `falhas_login` e `bloqueado_ate` em `usuario`. Colunas de auditoria que referenciam `usuario` (`criado_por_id`, `aprovado_por_id`, `baixado_por_id`, `repassado_por_id`, `registrado_por_id`) não são desenhadas no DER para preservar a legibilidade.

#let T = (
  usuario: (
    ("id", "BIGINT", "PK, auto-incremento identity", "Identificador interno do usuário."),
    ("nome", "VARCHAR(120)", "NN", "Nome completo do usuário, exibido na interface."),
    ("email", "VARCHAR(160)", "UK em `lower(email)`, NN", "Endereço de e-mail usado como identificação no login; único sem distinguir maiúsculas (RN14)."),
    ("senha_hash", "VARCHAR(255)", "NN", "Hash adaptativo da senha (`bcrypt`, custo 12); a senha em texto nunca é gravada nem retornada pela API (RNF-01)."),
    ("papel", "VARCHAR(15)", "NN, CHECK: ADMINISTRADOR, FINANCEIRO, MOTORISTA, CLIENTE", "Perfil de acesso do usuário (RBAC); define o que ele pode fazer e ver."),
    ("ativo", "BOOLEAN", "NN, padrão verdadeiro", "Indica se o usuário pode acessar o sistema; usuários são inativados, não excluídos (RN11)."),
    ("deve_trocar_senha", "BOOLEAN", "NN, padrão falso", "Exige troca obrigatória de senha no próximo acesso (CA-15, RF-AUT-09)."),
    ("falhas_login", "SMALLINT", "NN, padrão 0", "Contagem de falhas consecutivas de login; zera no sucesso ou após o bloqueio (RF-AUT-01)."),
    ("bloqueado_ate", "TIMESTAMPTZ", "—", "Fim do bloqueio temporário de login (15 min após 5 falhas); nulo quando não bloqueado."),
    ("versao", "BIGINT", "NN, padrão 0", "Versão para concorrência otimista em atualizações (D13)."),
    ("criado_em", "TIMESTAMPTZ", "NN, padrão `now()`", "Data e hora de criação do registro."),
    ("atualizado_em", "TIMESTAMPTZ", "NN, padrão `now()`", "Data e hora da última alteração do registro."),
  ),
  cooperado: (
    ("id", "BIGINT", "PK, auto-incremento identity", "Identificador interno do Cooperado."),
    ("usuario_id", "BIGINT", "FK → usuario, UK, NN (relação 1:1)", "Usuário de papel MOTORISTA com que o Cooperado acessa o sistema (RN14)."),
    ("matricula", "VARCHAR(20)", "UK, NN", "Número de matrícula do Cooperado na cooperativa."),
    ("nome", "VARCHAR(120)", "NN", "Nome completo do motorista associado."),
    ("cpf", "VARCHAR(11)", "UK, NN, CHECK `^[0-9]{11}$`", "CPF do Cooperado, somente dígitos."),
    ("telefone", "VARCHAR(20)", "—", "Telefone de contato (opcional)."),
    ("data_ingresso", "DATE", "NN", "Data em que o motorista ingressou na cooperativa."),
    ("ativo", "BOOLEAN", "NN, padrão verdadeiro", "Indica se o Cooperado está ativo; inativo não pode ser vinculado a novos contratos (RN13)."),
    ("criado_em", "TIMESTAMPTZ", "NN, padrão `now()`", "Data e hora de criação do registro."),
    ("atualizado_em", "TIMESTAMPTZ", "NN, padrão `now()`", "Data e hora da última alteração do registro."),
  ),
  cliente: (
    ("id", "BIGINT", "PK, auto-incremento identity", "Identificador interno do Cliente."),
    ("usuario_id", "BIGINT", "FK → usuario, UK, NN (relação 1:1)", "Usuário de papel CLIENTE com que o Cliente consulta o sistema (RN14)."),
    ("nome", "VARCHAR(120)", "NN", "Nome ou razão social do Cliente."),
    ("documento", "VARCHAR(14)", "UK, NN, CHECK CPF (11) ou CNPJ (14) só dígitos", "CPF (pessoa física) ou CNPJ (pessoa jurídica) do Cliente."),
    ("telefone", "VARCHAR(20)", "—", "Telefone de contato (opcional)."),
    ("email_contato", "VARCHAR(160)", "—", "E-mail de contato do Cliente (opcional); distinto do e-mail de login do usuário."),
    ("ativo", "BOOLEAN", "NN, padrão verdadeiro", "Indica se o Cliente está ativo; inativo não pode ser vinculado a novos contratos (RN13)."),
    ("criado_em", "TIMESTAMPTZ", "NN, padrão `now()`", "Data e hora de criação do registro."),
    ("atualizado_em", "TIMESTAMPTZ", "NN, padrão `now()`", "Data e hora da última alteração do registro."),
  ),
  contrato: (
    ("id", "BIGINT", "PK, auto-incremento identity", "Identificador interno do contrato."),
    ("cooperado_id", "BIGINT", "FK → cooperado, NN", "Cooperado que presta o serviço (RN01)."),
    ("cliente_id", "BIGINT", "FK → cliente, NN", "Cliente que contrata o serviço (RN01)."),
    ("descricao", "VARCHAR(500)", "NN", "Descrição do serviço de transporte contratado; é onde ficam os dados do serviço, já que veículos não são modelados."),
    ("valor_total", "NUMERIC(12,2)", "NN, CHECK > 0", "Valor total do contrato em reais; a soma dos pagamentos gerados é igual a ele (RN05)."),
    ("modalidade", "VARCHAR(10)", "NN, CHECK: UNICO, MENSAL", "Forma de pagamento: parcela única ou parcelas mensais (RN05)."),
    ("num_parcelas", "SMALLINT", "NN, CHECK ≥ 1 (1 se UNICO; ≥ 2 se MENSAL)", "Quantidade de pagamentos gerados na aprovação."),
    ("dia_vencimento", "SMALLINT", "CHECK entre 1 e 28; obrigatório se MENSAL", "Dia do mês em que vencem as parcelas mensais; limitado a 28 para existir em todos os meses."),
    ("data_inicio", "DATE", "NN", "Início da vigência; base para calcular o primeiro vencimento (RN05)."),
    ("data_fim", "DATE", "CHECK ≥ data_inicio quando informada", "Fim da vigência do contrato (opcional)."),
    ("taxa_tipo", "VARCHAR(10)", "NN, CHECK: PERCENTUAL, FIXO", "Forma de cálculo da taxa da cooperativa: percentual sobre o valor bruto ou valor fixo por pagamento (RN02)."),
    ("taxa_valor", "NUMERIC(12,2)", "NN, CHECK > 0 (≤ 100 se PERCENTUAL)", "Valor da taxa: percentual (se PERCENTUAL) ou valor em reais por pagamento (se FIXO) (RN02)."),
    ("status", "VARCHAR(20)", "NN, CHECK: RASCUNHO, PENDENTE_APROVACAO, ATIVO, ENCERRADO, CANCELADO", "Situação do contrato no seu ciclo de vida (RN12)."),
    ("motivo_reprovacao", "VARCHAR(300)", "—", "Justificativa informada pelo administrador ao reprovar o contrato; preenchida apenas após reprovação."),
    ("criado_por_id", "BIGINT", "FK → usuario, NN", "Usuário que elaborou o contrato; não pode aprová-lo (RN12)."),
    ("aprovado_por_id", "BIGINT", "FK → usuario", "Administrador que aprovou o contrato (RN15); nulo antes da aprovação."),
    ("aprovado_em", "TIMESTAMPTZ", "—", "Data e hora da aprovação (RN15); nulo antes da aprovação."),
    ("versao", "BIGINT", "NN, padrão 0", "Versão para concorrência otimista (D13)."),
    ("criado_em", "TIMESTAMPTZ", "NN, padrão `now()`", "Data e hora de criação do registro."),
    ("atualizado_em", "TIMESTAMPTZ", "NN, padrão `now()`", "Data e hora da última alteração do registro."),
  ),
  pagamento: (
    ("id", "BIGINT", "PK, auto-incremento identity", "Identificador interno do pagamento."),
    ("contrato_id", "BIGINT", "FK → contrato, NN; UK com numero_parcela", "Contrato que originou o pagamento."),
    ("numero_parcela", "SMALLINT", "NN, CHECK ≥ 1; UK com contrato_id", "Posição da parcela no cronograma do contrato (1, 2, ...)."),
    ("data_vencimento", "DATE", "NN", "Data de vencimento da parcela; a situação 'em atraso' é derivada dela (P5)."),
    ("valor_bruto", "NUMERIC(12,2)", "NN, CHECK > 0", "Valor cobrado do Cliente nesta parcela."),
    ("valor_taxa", "NUMERIC(12,2)", "NN, CHECK ≥ 0 e ≤ valor_bruto", "Taxa retida pela cooperativa, calculada na aprovação e congelada (RN03)."),
    ("valor_liquido", "NUMERIC(12,2)", "NN, CHECK = valor_bruto − valor_taxa", "Valor a repassar ao Cooperado: bruto menos a taxa (RN03)."),
    ("status", "VARCHAR(10)", "NN, CHECK: PREVISTO, PAGO, REPASSADO, CANCELADO", "Situação da parcela: aguardando pagamento, paga pelo Cliente, repassada ao Cooperado ou cancelada (RN04, RN06)."),
    ("data_baixa", "DATE", "obrigatória se PAGO ou REPASSADO", "Data em que o Cliente pagou à cooperativa (baixa)."),
    ("baixado_por_id", "BIGINT", "FK → usuario", "Usuário que registrou a baixa (RN15)."),
    ("data_repasse", "DATE", "obrigatória se REPASSADO", "Data em que a cooperativa transferiu o valor líquido ao Cooperado."),
    ("repassado_por_id", "BIGINT", "FK → usuario", "Usuário que registrou o repasse (RN15)."),
    ("observacao", "VARCHAR(300)", "—", "Observação livre da baixa; também guarda a justificativa de um estorno (opcional)."),
    ("versao", "BIGINT", "NN, padrão 0", "Versão para concorrência otimista (D13)."),
    ("criado_em", "TIMESTAMPTZ", "NN, padrão `now()`", "Data e hora de criação do registro."),
    ("atualizado_em", "TIMESTAMPTZ", "NN, padrão `now()`", "Data e hora da última alteração do registro."),
  ),
  despesa: (
    ("id", "BIGINT", "PK, auto-incremento identity", "Identificador interno da despesa."),
    ("origem", "VARCHAR(12)", "NN, CHECK: COOPERATIVA, COOPERADO", "Quem incorreu na despesa: a cooperativa ou um Cooperado (RN08)."),
    ("categoria", "VARCHAR(15)", "NN, CHECK: COMBUSTIVEL, PEDAGIO, MANUTENCAO, ADMINISTRATIVA, TRIBUTOS, OUTROS", "Classificação da despesa, usada nos totais por categoria (RN08, RF-DSP-05)."),
    ("descricao", "VARCHAR(300)", "NN", "Descrição livre da despesa."),
    ("valor", "NUMERIC(12,2)", "NN, CHECK > 0", "Valor da despesa em reais."),
    ("data_despesa", "DATE", "NN", "Data em que a despesa ocorreu."),
    ("cooperado_id", "BIGINT", "FK → cooperado; NN se COOPERADO, nulo se COOPERATIVA", "Cooperado que incorreu na despesa; usado no escopo do motorista (RN10)."),
    ("contrato_id", "BIGINT", "FK → contrato; nulo se COOPERATIVA; do mesmo Cooperado se informado", "Contrato ao qual a despesa se associa (opcional)."),
    ("registrado_por_id", "BIGINT", "FK → usuario, NN", "Usuário que lançou a despesa."),
    ("versao", "BIGINT", "NN, padrão 0", "Versão para concorrência otimista (D13)."),
    ("criado_em", "TIMESTAMPTZ", "NN, padrão `now()`", "Data e hora de criação do registro."),
    ("atualizado_em", "TIMESTAMPTZ", "NN, padrão `now()`", "Data e hora da última alteração do registro."),
  ),
  refresh_token: (
    ("id", "BIGINT", "PK, auto-incremento identity", "Identificador interno do _refresh token_ (tabela técnica de sessão)."),
    ("usuario_id", "BIGINT", "FK → usuario, NN", "Usuário dono da sessão; índice para revogar todos os _tokens_ de um usuário."),
    ("token_hash", "VARCHAR(64)", "UK, NN", "SHA-256 em hexadecimal do _refresh token_; o valor puro nunca é gravado."),
    ("familia", "UUID", "NN", "Identificador da cadeia de rotação; o reuso de um _token_ usado revoga a família (CA-12)."),
    ("expira_em", "TIMESTAMPTZ", "NN", "Instante de expiração do _refresh token_ (7 dias, RNF-02)."),
    ("usado_em", "TIMESTAMPTZ", "—", "Preenchido quando o _token_ é trocado por outro; reuso posterior dispara a revogação da família."),
    ("revogado_em", "TIMESTAMPTZ", "—", "Preenchido em logout, troca ou redefinição de senha, inativação do usuário ou reuso detectado."),
    ("criado_em", "TIMESTAMPTZ", "NN, padrão `now()`", "Data e hora de criação do registro."),
  ),
)

#let tags(c) = {
  let t = ()
  if c.starts-with("PK") { t.push("PK") }
  if c.contains("FK") { t.push("FK") }
  if c.contains("UK") { t.push("UK") }
  t.join(" ")
}
#let ent(nome) = {
  let cols = T.at(nome)
  box(width: 3.9cm, {
    set block(spacing: 0pt)
    block(width: 100%, fill: soft, inset: 4pt, align(center, text(size: 8pt, weight: "bold", raw(nome))))
    line(length: 100%, stroke: 0.5pt)
    show raw: set text(size: 6.6pt)
    grid(
      columns: (1fr, auto), inset: (x: 4pt, y: 1.5pt), align: left,
      ..cols.map(c => (raw(c.at(0)), text(size: 5.8pt, weight: "bold", fill: accent, tags(c.at(2))))).flatten(),
    )
  })
}
#let en(pos, nome) = node(pos, ent(nome), name: label(nome), shape: fletcher.shapes.rect, stroke: 0.7pt, fill: white, inset: 0pt)
#let rel(a, b, ca, cb, lbl) = (
  edge(a, b, "-", stroke: 0.8pt, label: text(size: 7pt, style: "italic", lbl), label-fill: true),
  edge(a, b, "-", stroke: none, label: text(size: 7.5pt, weight: "bold", ca), label-pos: 0.1, label-side: left, label-sep: 3pt),
  edge(a, b, "-", stroke: none, label: text(size: 7.5pt, weight: "bold", cb), label-pos: 0.9, label-side: left, label-sep: 3pt),
)

#figure(
  diagram(
    ..nstyle, spacing: (2.1cm, 1.0cm),
    en((1,0), "usuario"), en((0,0), "cliente"), en((2,0), "cooperado"),
    en((0,1), "refresh_token"),
    en((1,1), "contrato"), en((1,2), "pagamento"), en((2,2), "despesa"),
    ..rel(<usuario>, <cliente>, "1", "1", "acessa"),
    ..rel(<usuario>, <cooperado>, "1", "1", "acessa"),
    ..rel(<usuario>, <refresh_token>, "1", "N", "emite"),
    ..rel(<cliente>, <contrato>, "1", "N", "contrata"),
    ..rel(<cooperado>, <contrato>, "1", "N", "executa"),
    ..rel(<contrato>, <pagamento>, "1", "N", "gera"),
    ..rel(<cooperado>, <despesa>, "0..1", "N", "origina"),
    ..rel(<contrato>, <despesa>, "0..1", "N", "associa"),
  ),
  caption: [Diagrama entidade-relacionamento (PK = chave primária, FK = estrangeira, UK = única). `refresh_token` é a tabela técnica da sessão; veículos não são modelados.],
)

#for (nome, cols) in T {
  figure(
    {
      set text(size: 8.5pt)
      show raw: set text(size: 8pt)
      table(
        columns: (auto, auto, 1fr, 1.3fr),
        fill: head-fill, align: left, inset: 3.5pt,
        table.header[*Coluna*][*Tipo*][*Restrições*][*Descrição*],
        ..cols.map(c => (raw(c.at(0)), c.at(1), c.at(2), c.at(3))).flatten(),
      )
    },
    caption: [Dicionário de dados: entidade #raw(nome)],
  )
}

*Restrições entre colunas e de integridade* (implementadas como `CHECK`, `UNIQUE` ou verificadas na camada de serviço): `despesa.origem = 'COOPERATIVA'` implica `cooperado_id` e `contrato_id` nulos; `origem = 'COOPERADO'` implica `cooperado_id` não nulo e, se `contrato_id` for informado, o contrato deve pertencer ao mesmo Cooperado; `taxa_valor ≤ 100` quando `taxa_tipo = 'PERCENTUAL'`; `data_fim ≥ data_inicio` quando informada; `modalidade = 'UNICO'` exige `num_parcelas = 1`, e `MENSAL` exige `num_parcelas ≥ 2` e `dia_vencimento` entre 1 e 28; pagamentos `PAGO` ou `REPASSADO` exigem `data_baixa`, e `REPASSADO` exige `data_repasse`; `valor_taxa ≤ valor_bruto` e `valor_liquido = valor_bruto − valor_taxa`; `(contrato_id, numero_parcela)` é único; a soma de `pagamento.valor_bruto` por contrato é igual a `contrato.valor_total` (RN05). No modelo físico, as restrições equivalentes estão nas migrações Flyway (`CHECK`, `UNIQUE` e chaves estrangeiras).

== Estados do contrato e do pagamento
#figure(
  dg(
    spacing: (1.3cm, 2.0cm),
    node((0,0), [], shape: circle, radius: 3.5pt, fill: ink, stroke: none, inset: 0pt, name: <ini>),
    node((1,0), [RASCUNHO], name: <rasc>, shape: fletcher.shapes.pill, width: 2.3cm),
    node((2,0), [PENDENTE\_APROVACAO], name: <pend>, shape: fletcher.shapes.pill, width: 3.0cm),
    node((3,0), [ATIVO], name: <ativo>, shape: fletcher.shapes.pill, width: 1.8cm),
    node((4,0), [ENCERRADO], name: <enc>, shape: fletcher.shapes.pill, width: 2.3cm, stroke: 1.2pt),
    node((2,1), [CANCELADO], name: <canc>, shape: fletcher.shapes.pill, width: 2.3cm, stroke: 1.2pt),
    edge(<ini>, <rasc>, "-|>"),
    edge(<rasc>, <pend>, "-|>", bend: 25deg, label: [submeter], label-side: left),
    edge(<pend>, <rasc>, "--|>", bend: 25deg, label: [reprovar (motivo)], label-side: left),
    edge(<pend>, <ativo>, "-|>", label: [aprovar], label-side: left),
    edge(<ativo>, <enc>, "-|>", label: [encerrar], label-side: left),
    edge(<rasc>, (1,1), <canc>, "-|>", label: [cancelar], label-side: left),
    edge(<pend>, <canc>, "-|>", label: [cancelar], label-side: left),
    edge(<ativo>, (3,1), <canc>, "-|>", label: [cancelar], label-side: right),
  ),
  caption: [Máquina de estados do contrato (RN12). Aprovar gera os pagamentos na mesma transação. ENCERRADO e CANCELADO são finais.],
)

#figure(
  dg(
    spacing: (1.7cm, 1.3cm),
    node((0,0), [], shape: circle, radius: 3.5pt, fill: ink, stroke: none, inset: 0pt, name: <ini>),
    node((1,0), [PREVISTO], name: <prev>, shape: fletcher.shapes.pill, width: 2.2cm),
    node((2,0), [PAGO], name: <pago>, shape: fletcher.shapes.pill, width: 2.0cm),
    node((3,0), [REPASSADO], name: <rep>, shape: fletcher.shapes.pill, width: 2.4cm, stroke: 1.2pt),
    node((1,1), [CANCELADO], name: <canc>, shape: fletcher.shapes.pill, width: 2.4cm, stroke: 1.2pt),
    edge(<ini>, <prev>, "-|>", label: [aprovação do\ contrato], label-side: left),
    edge(<prev>, <pago>, "-|>", bend: 25deg, label: [baixa (FIN)], label-side: left),
    edge(<pago>, <prev>, "--|>", bend: 25deg, label: [estorno], label-side: left),
    edge(<pago>, <rep>, "-|>", label: [repasse (FIN)], label-side: left),
    edge(<prev>, <canc>, "-|>", label: [cancelamento do contrato], label-side: right),
  ),
  caption: [Máquina de estados do pagamento (RN04, RN06, RN07). _Em atraso_ é derivado: situação PREVISTO com vencimento anterior à data atual (P5).],
)

== Fluxo financeiro
#figure(
  dg(
    spacing: (2.4cm, 1.0cm),
    node((1,0), [`valor_liquido = valor_bruto − valor_taxa` (RN03)], stroke: none, inset: 0pt),
    node((0,1), [*Cliente*\ paga o valor bruto], name: <c>, width: 2.7cm),
    node((1,1), [*Cooperativa*\ recebe, dá baixa e retém a taxa], name: <k>, width: 3.2cm, stroke: 1.1pt),
    node((2,1), [*Cooperado*\ recebe o valor líquido], name: <o>, width: 2.7cm),
    node((1,2), [*Receita da cooperativa*\ taxa (percentual ou fixa)], name: <r>, width: 3.4cm),
    edge(<c>, <k>, "-|>", label: [① baixa\ PREVISTO → PAGO], label-side: left),
    edge(<k>, <o>, "-|>", label: [② repasse\ PAGO → REPASSADO], label-side: left),
    edge(<k>, <r>, "-|>", label: [taxa retida], label-side: right),
  ),
  caption: [Fluxo do dinheiro: o contrato é entre Cliente e Cooperado; a cooperativa intermedeia.],
)

== Sequência do ciclo de vida de um contrato
#let seq-msg(x1, x2, y, body, dashed: false) = edge((x1, y), (x2, y), if dashed { "--|>" } else { "-|>" }, label: text(size: 6.8pt, body), label-side: left, label-sep: 2pt)
#let life = (stroke: 0.5pt + luma(150))
#figure(
  dg(
    spacing: (0.9cm, 0.85cm),
    node((0,0), [*Motorista*], width: 2.1cm), node((1,0), [*Administrador*], width: 2.3cm),
    node((2,0), [*Financeiro*], width: 2.1cm), node((3,0), [*API*], width: 2.0cm),
    node((4,0), [*Banco*], width: 2.0cm),
    edge((0,0), (0,11), "--", ..life), edge((1,0), (1,11), "--", ..life),
    edge((2,0), (2,11), "--", ..life), edge((3,0), (3,11), "--", ..life),
    edge((4,0), (4,11), "--", ..life),
    seq-msg(0, 3, 1, [1\. `POST /contratos` (rascunho)]),
    seq-msg(3, 4, 2, [valida RN01–03; INSERT contrato]),
    seq-msg(3, 0, 3, [201 Created], dashed: true),
    seq-msg(0, 3, 4, [2\. `POST /contratos/{id}/submissao`]),
    seq-msg(3, 4, 5, [status = PENDENTE]),
    seq-msg(1, 3, 6, [3\. `POST /contratos/{id}/aprovacao`]),
    seq-msg(3, 4, 7, [transação: ATIVO + INSERT pagamentos]),
    seq-msg(3, 1, 8, [200 OK (contrato ativo)], dashed: true),
    seq-msg(2, 3, 9, [4\. `POST /pagamentos/{id}/baixa`]),
    seq-msg(2, 3, 10, [5\. `POST /pagamentos/{id}/repasse`]),
  ),
  caption: [Sequência: da elaboração do contrato ao repasse (as chamadas partem da interface web e cada passo valida papel, escopo e estado).],
)

== Mapa de navegação da interface web <sec-navegacao>
#block(sticky: true)[O mapa mostra a estrutura de telas e o acesso por papel. Telas de listagem seguem o mesmo padrão (RF-WEB-03), e as de cadastro usam um formulário comum de criação e edição (RF-WEB-04).]
#figure(
  dg(
    spacing: (1.0cm, 0.3cm),
    node((0,3), [*Login*], name: <login>, width: 1.6cm),
    node((1,3), [*Painel inicial*\ indicadores\ por papel], name: <painel>, width: 2.4cm),
    node((2,0), [*Usuários*\ ADM], name: <m0>, width: 3.0cm),
    node((2,1), [*Cooperados*\ ADM, FIN; MOT: próprio], name: <m1>, width: 3.0cm),
    node((2,2), [*Clientes*\ ADM, FIN, MOT; CLI: próprio], name: <m2>, width: 3.0cm),
    node((2,3), [*Contratos*\ todos os papéis], name: <m3>, width: 3.0cm),
    node((2,4), [*Pagamentos*\ todos os papéis], name: <m4>, width: 3.0cm),
    node((2,5), [*Despesas*\ ADM, FIN, MOT], name: <m5>, width: 3.0cm),
    node((2,6), [*Relatórios*\ ADM, FIN, MOT], name: <m6>, width: 3.0cm),
    node((3,1), [*Formulário*\ criar e editar], name: <form>, width: 2.5cm),
    node((3,3), [*Detalhe do contrato*\ cronograma e transições], name: <det>, width: 2.5cm),
    node((3,4), [*Baixa e repasse*\ somente FIN], name: <br>, width: 2.5cm),
    edge(<login>, <painel>, "-|>"),
    edge(<painel>, <m0>, "-|>"), edge(<painel>, <m1>, "-|>"), edge(<painel>, <m2>, "-|>"),
    edge(<painel>, <m3>, "-|>"), edge(<painel>, <m4>, "-|>"), edge(<painel>, <m5>, "-|>"),
    edge(<painel>, <m6>, "-|>"),
    edge(<m0>, <form>, "-|>"), edge(<m1>, <form>, "-|>"), edge(<m2>, <form>, "-|>"),
    edge(<m3>, <det>, "-|>"),
    edge(<m4>, <br>, "-|>"),
  ),
  caption: [Mapa de navegação por papel (estrutura de telas, sem projeto visual). As despesas e os contratos em rascunho também usam o formulário.],
)

// ───────────────────────── 10. Contrato da API ─────────────────────────
= Contrato da API (recursos e operações)

== Convenções
Base `/api/v1`; representação JSON em UTF-8; identificadores numéricos; campos em `snake_case`, iguais às colunas (`taxa_valor`, `cooperado_id`); enumerações em maiúsculas, iguais ao banco (`PENDENTE_APROVACAO`); valores monetários como número decimal com duas casas (`multipleOf: 0.01`); datas ISO 8601 (`date` para vencimentos e vigência; `date-time` em UTC para instantes). Operações de transição de estado (submeter, aprovar, baixar etc.) são _comandos_ por `POST` em sub-recurso, pois não são simples atualizações de campo e carregam regras próprias. A segurança usa o esquema `cookieAuth` (_cookie_ `ACCESS_TOKEN`); requisições de escrita (`POST`, `PUT`, `PATCH` e `DELETE`) exigem o cabeçalho `X-XSRF-TOKEN` igual ao _cookie_ `XSRF-TOKEN`, exceto `POST /auth/login` e `POST /auth/refresh`, que são públicos. A interface é servida na mesma origem da API (sem CORS habilitado).

Códigos de resposta: `200` (consulta/atualização), `201` (criação, com `Location`), `204` (exclusão ou operação sem corpo), `400` (requisição malformada), `401` (sem autenticação ou sessão inválida), `403` (papel sem permissão, CSRF ausente ou troca de senha pendente), `404` (recurso inexistente ou fora do escopo), `409` (transição inválida, conflito de estado ou divergência de `versao`) e `422` (regra de negócio violada). Erros seguem a RFC 9457 (NOTTINGHAM; WILDE; DALAL, 2023) em `application/problem+json`, com as extensões `campos_invalidos`, `codigo_regra` e `correlation_id`. Listagens aceitam `page` (inicia em 0), `size` (padrão 20, máximo 100), `sort` (somente campos declarados no contrato) e filtros por _query string_, retornando o envelope `{ content, page, size, total_elements, total_pages }`. As leituras de usuário, contrato, pagamento e despesa incluem `versao`, obrigatória em `PUT`; divergência responde `409`.

#let ep(m, path, desc, roles, rfid) = (raw(m), raw(path), desc, roles, raw(rfid))
#figure(
  {
    set text(size: 9pt)
    table(
      columns: (auto, auto, 1fr, auto, auto),
      fill: head-fill, align: left, inset: 3.8pt,
      table.header[*Método*][*Rota*][*Descrição*][*Papéis*][*RF*],
      ..(
        ep("POST", "/auth/login", [Autentica por e-mail e senha e define os _cookies_ de sessão.], "Público", "AUT-01"),
        ep("POST", "/auth/refresh", [Renova o par de _cookies_ com rotação do _refresh token_.], "Público", "AUT-04"),
        ep("POST", "/auth/logout", [Encerra a sessão e revoga os _refresh tokens_.], "Todos", "AUT-05"),
        ep("GET", "/auth/me", [Consulta usuário autenticado, papel, vínculo e `deve_trocar_senha`.], "Todos", "AUT-06"),
        ep("POST", "/auth/alterar-senha", [Altera a própria senha; obrigatória quando `deve_trocar_senha`.], "Todos", "AUT-03"),
        ep("POST", "/usuarios", [Cria usuário com `deve_trocar_senha = true`.], "ADM", "USR-01"),
        ep("GET", "/usuarios", [Lista usuários (filtros: papel, ativo).], "ADM", "USR-02"),
        ep("GET", "/usuarios/{id}", [Consulta usuário.], "ADM", "USR-02"),
        ep("PUT", "/usuarios/{id}", [Atualiza usuário (exige `versao`).], "ADM", "USR-03"),
        ep("PATCH", "/usuarios/{id}/situacao", [Inativa ou reativa usuário.], "ADM", "USR-04"),
        ep("POST", "/usuarios/{id}/redefinicao-senha", [Define senha temporária, marca `deve_trocar_senha` e revoga _refresh tokens_.], "ADM", "AUT-07"),
        ep("POST", "/cooperados", [Cadastra Cooperado e usuário (transação).], "ADM", "COO-01"),
        ep("GET", "/cooperados", [Lista Cooperados.], "ADM, FIN", "COO-02"),
        ep("GET", "/cooperados/{id}", [Consulta Cooperado (o motorista, apenas o próprio).], "ADM, FIN, MOT", "COO-02"),
        ep("PUT", "/cooperados/{id}", [Atualiza Cooperado.], "ADM", "COO-03"),
        ep("PATCH", "/cooperados/{id}/situacao", [Inativa ou reativa Cooperado.], "ADM", "COO-04"),
        ep("POST", "/clientes", [Cadastra Cliente e usuário (transação).], "ADM", "CLI-01"),
        ep("GET", "/clientes", [Lista Clientes.], "ADM, FIN, MOT", "CLI-02"),
        ep("GET", "/clientes/{id}", [Consulta Cliente (o cliente, apenas o próprio).], "ADM, FIN, MOT, CLI", "CLI-02"),
        ep("PUT", "/clientes/{id}", [Atualiza Cliente.], "ADM", "CLI-03"),
        ep("PATCH", "/clientes/{id}/situacao", [Inativa ou reativa Cliente.], "ADM", "CLI-04"),
        ep("POST", "/contratos", [Cria contrato em RASCUNHO.], "MOT, ADM", "CTR-01"),
        ep("GET", "/contratos", [Lista contratos (filtros: status, cooperado, cliente, período).], "Todos", "CTR-08"),
        ep("GET", "/contratos/{id}", [Detalha contrato com Cooperado, Cliente e pagamentos.], "Todos", "CTR-09"),
        ep("PUT", "/contratos/{id}", [Edita contrato em RASCUNHO (exige `versao`).], "MOT, ADM", "CTR-02"),
        ep("DELETE", "/contratos/{id}", [Exclui contrato em RASCUNHO.], "MOT, ADM", "CTR-10"),
        ep("POST", "/contratos/{id}/submissao", [RASCUNHO → PENDENTE_APROVACAO.], "MOT, ADM", "CTR-03"),
        ep("POST", "/contratos/{id}/aprovacao", [PENDENTE_APROVACAO → ATIVO; gera pagamentos.], "ADM", "CTR-04"),
        ep("POST", "/contratos/{id}/reprovacao", [PENDENTE_APROVACAO → RASCUNHO (corpo: motivo).], "ADM", "CTR-05"),
        ep("POST", "/contratos/{id}/encerramento", [ATIVO → ENCERRADO.], "ADM", "CTR-06"),
        ep("POST", "/contratos/{id}/cancelamento", [Estado não final → CANCELADO.], "ADM", "CTR-07"),
        ep("GET", "/contratos/{id}/pagamentos", [Lista pagamentos do contrato.], "Todos", "PAG-01"),
        ep("GET", "/pagamentos", [Lista pagamentos (filtros: situação, vencimento, em_atraso).], "Todos", "PAG-01"),
        ep("GET", "/pagamentos/{id}", [Consulta pagamento.], "Todos", "PAG-01"),
        ep("POST", "/pagamentos/{id}/baixa", [PREVISTO → PAGO.], "FIN", "PAG-02"),
        ep("POST", "/pagamentos/{id}/repasse", [PAGO → REPASSADO.], "FIN", "PAG-03"),
        ep("POST", "/pagamentos/{id}/estorno", [PAGO → PREVISTO (corpo: justificativa).], "ADM, FIN", "PAG-04"),
        ep("POST", "/despesas", [Registra despesa.], "ADM, FIN, MOT", "DSP-01"),
        ep("GET", "/despesas", [Lista despesas (filtros: origem, categoria, cooperado, período).], "ADM, FIN, MOT", "DSP-02"),
        ep("GET", "/despesas/{id}", [Consulta despesa.], "ADM, FIN, MOT", "DSP-02"),
        ep("PUT", "/despesas/{id}", [Atualiza despesa (exige `versao`).], "ADM, FIN, MOT", "DSP-03"),
        ep("DELETE", "/despesas/{id}", [Exclui despesa.], "ADM, FIN, MOT", "DSP-04"),
        ep("GET", "/despesas/totais", [Totais por categoria e período.], "ADM, FIN, MOT", "DSP-05"),
        ep("GET", "/cooperados/{id}/extrato", [Extrato do Cooperado no período.], "ADM, FIN, MOT", "REL-01"),
        ep("GET", "/relatorios/resumo-financeiro", [Resumo financeiro da cooperativa.], "ADM, FIN", "REL-02"),
        ep("GET", "/relatorios/inadimplencia", [Pagamentos em atraso agrupados no período (`data_inicio`/`data_fim`, por vencimento).], "ADM, FIN", "REL-03"),
        ep("GET", "/painel/indicadores", [Indicadores do painel conforme o papel.], "Todos", "REL-04"),
      ).flatten(),
    )
  },
  caption: [Recursos da API. O prefixo `RF-` foi omitido na última coluna.],
)

// ───────────────────────── 11. Permissões ─────────────────────────
= Matriz de permissões <sec-perm>
*T* = todos os registros; *P* = somente registros próprios (RN10); *—* = sem acesso. A interface web oculta os controles não permitidos (RF-WEB-02), mas a API é a autoridade final de autorização (RNF-03).

#let perm(a, adm, fin, mot, cli) = (a, adm, fin, mot, cli)
#figure(
  {
    set text(size: 9pt)
    table(
      columns: (1fr, auto, auto, auto, auto),
      fill: (x, y) => if y == 0 { soft },
      align: (left, center, center, center, center),
      table.header[*Recurso / operação*][*ADM*][*FIN*][*MOT*][*CLI*],
      ..(
        perm([Usuários: criar, listar, editar, inativar], "T", "—", "—", "—"),
        perm([Usuários: redefinir senha (senha temporária)], "T", "—", "—", "—"),
        perm([Sessão: consultar, renovar e encerrar], "P", "P", "P", "P"),
        perm([Alterar a própria senha (inclusive troca obrigatória no primeiro acesso)], "P", "P", "P", "P"),
        perm([Cooperados: criar, editar, inativar], "T", "—", "—", "—"),
        perm([Cooperados: consultar], "T", "T", "P", "—"),
        perm([Clientes: criar, editar, inativar], "T", "—", "—", "—"),
        perm([Clientes: consultar], "T", "T", "T (identificação)", "P"),
        perm([Contratos: criar, editar e excluir rascunho; submeter], "T", "—", "P", "—"),
        perm([Contratos: aprovar, reprovar, encerrar, cancelar], "T", "—", "—", "—"),
        perm([Contratos: consultar], "T", "T", "P", "P"),
        perm([Pagamentos: consultar], "T", "T", "P", "P"),
        perm([Pagamentos: baixa e repasse], "—", "T", "—", "—"),
        perm([Pagamentos: estorno de baixa], "T", "T", "—", "—"),
        perm([Despesas: registrar, editar, excluir], "T", "T", "P (origem COOPERADO)", "—"),
        perm([Despesas: consultar e totalizar], "T", "T", "P", "—"),
        perm([Relatórios: extrato do Cooperado], "T", "T", "P", "—"),
        perm([Relatórios: resumo financeiro e inadimplência], "T", "T", "—", "—"),
      ).flatten(),
    )
  },
  caption: [Autorização por papel (RBAC) com restrição por propriedade do recurso.],
)

// ───────────────────────── 12. Aceitação ─────────────────────────
= Critérios de aceitação
Cenários mínimos, no formato _dado–quando–então_, que servirão de base aos testes de integração. Os demais requisitos são verificados conforme as colunas "Verificação" e as regras de negócio associadas.

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (auto, 1fr, 1fr, 1.2fr),
      fill: head-fill, align: left, inset: 4.5pt,
      table.header[*ID*][*Dado*][*Quando*][*Então*],
      [CA-01], [Contrato PENDENTE_APROVACAO, MENSAL, valor total 6000,00, 3 parcelas, taxa PERCENTUAL de 10.], [O administrador aprova.], [Status ATIVO; 3 pagamentos PREVISTO com bruto 2000,00, taxa 200,00 e líquido 1800,00 (RF-CTR-04; RN03, RN05).],
      [CA-02], [Contrato em RASCUNHO com taxa FIXA de 500,00 e parcela de 400,00.], [O motorista submete.], [`422` com o campo `taxa_valor` indicado (RN03).],
      [CA-03], [Pagamento PREVISTO.], [O financeiro tenta registrar repasse.], [`409`; situação permanece PREVISTO (RN07).],
      [CA-04], [Contrato do motorista B.], [O motorista A consulta esse contrato.], [`404` (RN10, RNF-03).],
      [CA-05], [Contrato PENDENTE_APROVACAO.], [O motorista tenta aprovar.], [`403`; contrato permanece PENDENTE_APROVACAO (RN12).],
      [CA-06], [Despesa de origem COOPERATIVA.], [Informa-se `cooperado_id`.], [`422` (RN08).],
      [CA-07], [Contrato ATIVO com pagamento PAGO e sem repasse.], [O administrador tenta encerrar.], [`409` (RN06).],
      [CA-08], [Motorista autenticado na interface.], [Abre o detalhe de um contrato PENDENTE_APROVACAO.], [Nenhuma ação de aprovar ou reprovar é exibida (RF-WEB-02; RN12).],
      [CA-09], [Formulário de contrato com taxa fixa maior que a parcela.], [O usuário envia e a API responde `422`.], [A mensagem aparece junto ao campo `taxa_valor` (RF-WEB-04).],
      [CA-10], [Sessão com _token_ de acesso expirado.], [O usuário aciona qualquer tela, a API responde `401`, a interface tenta uma única renovação por `POST /auth/refresh` e ela falha.], [A interface limpa a sessão e redireciona ao _login_ (RF-WEB-01, RF-AUT-04).],
      [CA-11], [Usuário autenticado com _cookies_ válidos.], [Envia `POST` sem o cabeçalho `X-XSRF-TOKEN`.], [`403`; nenhum dado é alterado (RF-AUT-08).],
      [CA-12], [_Refresh token_ já utilizado em uma renovação.], [O mesmo valor é apresentado de novo.], [`401` e revogação de toda a família do _token_ (RF-AUT-04).],
      [CA-13], [Banco com dados de teste e um backup recente.], [`restore-check` restaura o último snapshot em banco descartável e executa `invariants.sql`.], [A restauração conclui sem erro e a RN05 (soma dos brutos das parcelas igual ao `valor_total` em contratos `ATIVO`/`ENCERRADO`) é satisfeita (RNF-22).],
      [CA-14], [Banco vazio, e banco no esquema da última _tag_.], [As migrações são aplicadas.], [Concluem sem erro e o Hibernate valida o esquema (RNF-05).],
      [CA-15], [Usuário criado pelo administrador com `deve_trocar_senha`.], [Tenta listar contratos antes de trocar a senha.], [`403` com `codigo_regra` indicando a troca; após a troca, o acesso é liberado (RF-AUT-09).],
    )
  },
  caption: [Cenários de aceitação.],
)

// ───────────────────────── 13. Riscos ─────────────────────────
= Riscos e gestão de mudanças

#figure(
  {
    set text(size: 9pt)
    table(
      columns: (auto, 1fr, 1fr),
      fill: head-fill, align: left,
      table.header[*Risco*][*Descrição*][*Mitigação*],
      [R1], [Premissas P1–P8 e definições ainda em aberto (por exemplo, PD14) não confirmadas pelo stakeholder geram retrabalho.], [Validar as premissas no marco da fase 1 e registrar a resposta neste documento e no Design.],
      [R2], [Crescimento de escopo (veículos, pagamento online, ampliação do _front-end_).], [Escopo fechado na seção 1.3; mudanças somente por solicitação registrada e nova versão do documento.],
      [R3], [Ambiguidade da taxa fixa em contratos mensais.], [Regra explícita em RN02 (por pagamento) e cenário de teste CA-02.],
      [R4], [Erros de arredondamento monetário.], [`NUMERIC(12,2)`, `RoundingMode.HALF_UP`, resíduo na última parcela (RN05) e testes de soma.],
      [R5], [Tempo insuficiente para todos os requisitos.], [Priorização E/I/D; entrega incremental por módulo em ramos `feat/*` curtos, com testes junto de cada módulo.],
      [R6], [Conflitos de integração no Git.], [Ramos curtos, _pull requests_ pequenos e revisão cruzada.],
      [R7], [A interface web amplia o esforço e ameaça o prazo.], [Telas padronizadas e reutilizáveis (listagem, formulário, detalhe, tabela própria); entrega vertical por módulo; priorização E/I/D.],
      [R8], [Deriva entre os quatro repositórios (versões incompatíveis do contrato).], [Contrato como fonte; _oasdiff_; Schemathesis no backend; compilação do front contra tipos gerados; teste ponta a ponta no repositório de infraestrutura.],
      [R9], [Alteração incompatível no contrato propaga-se a dois consumidores.], [Política de versionamento; `deprecated` antes de remover; PRs coordenados.],
      [R10], [Automação de _release_ combinada com Git Flow pode travar o fluxo (PR de retorno, PR de release).], [Fluxo descrito e automatizado; experimentar no M0 com repositórios vazios antes de haver código.],
      [R11], [Leitura de pacotes do GitHub Packages exige _token_ também para pacotes públicos.], [`GITHUB_TOKEN` no CI; _token_ pessoal com leitura de pacotes documentado no README; alternativa: publicar em registros públicos (PD02).],
      [R12], [Complexidade de _cookies_, CSRF e renovação de _tokens_ na SPA.], [Cliente HTTP único; testes CA-10, CA-11 e CA-12; Spring Security com configuração padrão para SPAs.],
      [R13], [Compatibilidade das bibliotecas com versões _major_ recentes (Spring Boot 4, Jackson 3, Mantine 9, Vite).], [Fixar versões no M0; Dependabot agrupado; verificar o gerador do contrato com `useSpringBoot4` e `useJackson3`.],
      [R14], [Testcontainers e _builds_ de imagem alongam o CI.], [Cache de dependências; testes pesados só em PR; paralelismo de _jobs_.],
      [R15], [Backup existente mas nunca restaurado.], [`restore-check` no CI e na rotina; CA-13.],
      [R16], [Certificado ACME não emitido (domínio, portas ou limites).], [Volume persistente para `caddy_data`; teste prévio com o ambiente de homologação do Let's Encrypt; _runbook_.],
    )
  },
  caption: [Registro de riscos.],
)

*Gestão de mudanças.* Qualquer alteração de requisito após a aprovação do documento segue o fluxo: solicitação registrada → análise de impacto (RF, RN, DER, API, testes) → aprovação → atualização desta especificação em ramo `docs/*` no repositório âncora e incremento da versão, com propagação por PR aos repositórios afetados (contrato, backend, front e infraestrutura) conforme o impacto. Quando a mudança afeta o contrato, a compatibilidade segue a política de versionamento do Design e os PRs coordenados nos consumidores. Exceções temporárias de verificação (como a varredura Trivy não bloqueante no backend até o M6) ficam registradas no Design e no CI.

#heading(numbering: none)[Referências]
#set par(first-line-indent: 0pt, justify: false, leading: 0.65em)

CONVENTIONAL COMMITS. *Conventional Commits 1.0.0*. [S. l.]: [s. n.], [s. d.]. Disponível em: https://www.conventionalcommits.org/. Acesso em: 31 out. 2026.

DRIESSEN, Vincent. *A successful Git branching model*. [S. l.]: [s. n.], 2010. Disponível em: https://nvie.com/posts/a-successful-git-branching-model/. Acesso em: 31 out. 2026.

ELMASRI, Ramez; NAVATHE, Shamkant B. *Sistemas de banco de dados*. 7. ed. São Paulo: Pearson, 2018.

FIELDING, Roy Thomas. *Architectural styles and the design of network-based software architectures*. 2000. Tese (Doutorado em Informação e Ciência da Computação) – University of California, Irvine, 2000.

ISO/IEC. *ISO/IEC 25010:2011*: systems and software engineering – systems and software Quality Requirements and Evaluation (SQuaRE) – system and software quality models. Geneva: ISO, 2011.

ISO/IEC/IEEE. *ISO/IEC/IEEE 29148:2018*: systems and software engineering – life cycle processes – requirements engineering. Geneva: ISO, 2018.

NOTTINGHAM, Mark; WILDE, Erik; DALAL, Sanjay. *RFC 9457*: problem details for HTTP APIs. [S. l.]: Internet Engineering Task Force, 2023. Disponível em: https://www.rfc-editor.org/info/rfc9457/. Acesso em: 31 out. 2026.

PRESSMAN, Roger S.; MAXIM, Bruce R. *Engenharia de software*: uma abordagem profissional. 8. ed. Porto Alegre: AMGH, 2016.

PRESTON-WERNER, Tom. *Semantic Versioning 2.0.0*. [S. l.]: [s. n.], 2013. Disponível em: https://semver.org/. Acesso em: 31 out. 2026.

ROYCE, Winston W. Managing the development of large software systems. In: IEEE WESCON, 1970. *Proceedings* [...]. [S. l.]: IEEE, 1970.

SOMMERVILLE, Ian. *Engenharia de software*. 10. ed. São Paulo: Pearson, 2018.

WIEGERS, Karl; BEATTY, Joy. *Software requirements*. 3. ed. Redmond: Microsoft Press, 2013.
