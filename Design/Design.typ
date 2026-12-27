#import "@local/abntyp-ufla:0.1.0": *

#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

// ───────────────────────── Dados do documento ─────────────────────────
#let titulo-doc = "Documento de Design de Software"
#let subtitulo-doc = "Arquitetura, stack, contrato da API, infraestrutura e entrega contínua do sistema de gestão de uma cooperativa de transportes"
#let projeto-doc = "Projeto de disciplina: API REST e interface web para cooperativa de transportes"
#let instituicao-doc = "Universidade Federal de Lavras"
#let autores-doc = ((name: "Arthur Valadares Campideli", qualification: "Discente"),
(name: "Júlia Ribeiro Souza", qualification: "Discente"),)
#let local-doc = "Lavras"
#let ano-doc = 2026

// ───────────────────────── Formatação ABNT (NBR 10719, 14724, 6024, 6027, 6028) ─────────────────────────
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

#set figure.caption(position: top, separator: [ – ])
#show figure.caption: set text(size: 10pt)
#show figure.where(kind: table): set figure(supplement: [Quadro])
#show figure.where(kind: table): set block(breakable: true)
#show figure: it => {
  it
  align(center, text(size: 10pt)[Fonte: Elaborado pelos autores.])
  v(0.8em)
}
#show heading: it => if it.level == 1 { it } else { block(sticky: true, it) }
#show raw: set text(size: 10pt)
#show table: set par(first-line-indent: 0pt, leading: 0.55em, justify: false)
#show table: it => { show raw: set text(size: 8.5pt); it }
#set table(stroke: 0.4pt + luma(130), inset: 5pt, align: left)
#set list(spacing: 0.9em)

#let soft = luma(232)
#let ink = luma(20)
#let accent = rgb("#1f4e79")
#let nstyle = (node-stroke: 0.6pt, edge-stroke: 0.6pt, node-inset: 5pt)
#let dg(..args) = {
  show raw: set text(size: 7pt)
  set par(justify: false, first-line-indent: 0pt, leading: 0.55em)
  text(size: 8pt, hyphenate: false, diagram(..nstyle, ..args))
}
#let seq-msg(x1, x2, y, body, dashed: false) = edge((x1, y), (x2, y), if dashed { "--|>" } else { "-|>" }, label: text(size: 6.8pt, body), label-side: left, label-sep: 2pt)
#let life = (stroke: 0.5pt + luma(150))
#let head-fill = (_, y) => if y == 0 { soft }

// Quadro padrão: legenda, colunas e células (a primeira linha é o cabeçalho).
#let quadro(legenda, colunas, ..celulas) = figure(
  kind: table,
  {
    set text(size: 9pt)
    table(columns: colunas, fill: head-fill, align: left, inset: 4.5pt, ..celulas)
  },
  caption: legenda,
)

// Listagem de código ou configuração (figura própria, não entra na lista de quadros).
#let codigo(legenda, corpo) = figure(
  kind: raw,
  supplement: [Código],
  align(left, block(width: 100%, fill: luma(246), stroke: 0.4pt + luma(170), inset: 6pt, {
    show raw: set text(size: 7.5pt)
    set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    corpo
  })),
  caption: legenda,
)

// ───────────────────────── Elementos pré-textuais ─────────────────────────
#report-cover(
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
  palavras-chave: ("Design de software", "Arquitetura", "Contrato de API", "OpenAPI", "Spring Boot", "React", "Integração contínua", "Docker"),
)[
  Este documento apresenta o projeto (design) do sistema de gestão de uma cooperativa de transportes, cujos requisitos foram formalizados na Especificação de Requisitos de Software. Ele registra as decisões de arquitetura tomadas em uma quinta rodada de elicitação com perguntas de múltipla escolha e consolidada com o stakeholder: quatro repositórios independentes de produto (contrato da API, backend, infraestrutura e front-end), contrato escrito antes do código em OpenAPI e distribuído como pacotes versionados, backend em Java com Spring Boot, Hibernate e Flyway sobre PostgreSQL 18, front-end em React com TypeScript e Mantine, autenticação própria por _tokens_ em _cookies_ protegidos, implantação com Docker Compose e TLS, e integração contínua com GitHub Actions, versionamento semântico e publicação de imagens. O documento detalha a estrutura de cada parte, o modelo físico do banco, a estratégia de ramificação, as verificações automatizadas, os requisitos não funcionais revisados, o plano de implementação e os riscos, e consolida as alterações já incorporadas à especificação.
]

#lista-ilustracoes()

#align(center, text(weight: "bold", size: 12pt)[LISTA DE QUADROS])
#v(1.5em)
#outline(title: none, target: figure.where(kind: table))
#pagebreak()

#lista-siglas((
  "ABNT": "Associação Brasileira de Normas Técnicas",
  "ACME": "Automatic Certificate Management Environment",
  "ADR": "Architecture Decision Record",
  "API": "Application Programming Interface",
  "CA": "Critério de Aceitação",
  "CI": "Continuous Integration",
  "CORS": "Cross-Origin Resource Sharing",
  "CRUD": "Create, Read, Update, Delete",
  "CSP": "Content Security Policy",
  "CSRF": "Cross-Site Request Forgery",
  "DER": "Diagrama Entidade-Relacionamento",
  "DTO": "Data Transfer Object",
  "GHCR": "GitHub Container Registry",
  "HSTS": "HTTP Strict Transport Security",
  "HTTP": "Hypertext Transfer Protocol",
  "JPA": "Jakarta Persistence API",
  "JSON": "JavaScript Object Notation",
  "JWT": "JSON Web Token",
  "LGPD": "Lei Geral de Proteção de Dados Pessoais",
  "OCI": "Open Container Initiative",
  "RBAC": "Role-Based Access Control",
  "REST": "Representational State Transfer",
  "RF": "Requisito Funcional",
  "RN": "Regra de Negócio",
  "RNF": "Requisito Não Funcional",
  "RPO": "Recovery Point Objective",
  "RTO": "Recovery Time Objective",
  "SPA": "Single-Page Application",
  "SQL": "Structured Query Language",
  "TLS": "Transport Layer Security",
))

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

#counter(page).update(1)
#set page(numbering: "1", number-align: top + right)

// ───────────────────────── 1. Introdução ─────────────────────────
= Introdução

== Propósito e escopo
Este documento é o artefato de saída da fase de *Projeto* do modelo em cascata adotado na Especificação de Requisitos de Software (doravante _especificação_). Ele traduz os requisitos aprovados em decisões de arquitetura e de engenharia: organização em quatro repositórios, contrato da API, estrutura do backend e do front-end, persistência e migrações, autenticação, infraestrutura, integração contínua, estratégia de testes e plano de implementação. A descrição segue a lógica da ISO/IEC/IEEE 42010 (ISO/IEC/IEEE, 2022): cada visão responde a preocupações de partes interessadas identificadas, e cada decisão relevante é registrada no formato de _Architecture Decision Record_ (NYGARD, 2011).

As decisões resultam da quinta rodada de elicitação, conduzida com o mesmo método das quatro rodadas anteriores (perguntas fechadas de múltipla escolha, 42 perguntas) e consolidada com o stakeholder em @sec-decisoes. O documento *não repete* os requisitos: ele os referencia por identificador (RF, RN, RNF, CA). As decisões que alteram ou refinam o texto da especificação estão consolidadas em @sec-delta e já foram incorporadas ao Levantamento de Requisitos, que é a referência vigente.

Ficam fora deste documento o código-fonte, o projeto visual das telas e a escolha de um provedor de nuvem (apenas o caminho de migração é descrito, @sec-nuvem).

== Convenções
#quadro([Identificadores usados neste documento.], (auto, 1fr),
  table.header[*Prefixo*][*Significado*],
  [`D01`…], [Decisão de design, registrada em @sec-decisoes. D01 a D37 vêm das respostas do stakeholder; D38 a D42 são decisões complementares do projetista aprovadas e incorporadas.],
  [`Δ01`…], [Alteração já incorporada à especificação (@sec-delta).],
  [`PD01`…], [Pendência, premissa de design ou definição registrada (@sec-pendencias).],
  [RF, RN, RNF, CA, UC], [Identificadores da especificação, usados sem redefinição.],
)

== Alterações incorporadas à especificação <sec-delta>
As decisões de design refinaram pontos da especificação original. Todas as alterações abaixo já foram incorporadas ao Levantamento de Requisitos vigente, que passou a refletir os quatro repositórios de produto, o modelo de ramificação adaptado, PostgreSQL 18, a autenticação por _cookies_ com _refresh token_, o modelo físico revisado, as rotas adicionais, os requisitos não funcionais revisados e o plano de módulos.

#quadro([Alterações incorporadas à especificação.], (auto, 1fr, 1fr, 1fr),
  table.header[*ID*][*Item afetado*][*Alteração*][*Motivo*],
  [`Δ01`], [P6; seção 2.2 (um repositório com `api/` e `web/`).], [Quatro repositórios: `gcc188-api-contract`, `gcc188-backend`, `gcc188-front` e `gcc188-infra`. Commits passam a usar o módulo como escopo (por exemplo `feat(contratos): ...`).], [D03.],
  [`Δ02`], [Seção 2.2 (`main`, `release/*`, `hotfix/*`).], [Ramo principal chamado `master`. Em backend e front, `master` só recebe PR de `develop` (ou do PR de release automatizado); `release/*` é substituído pelo PR de release; _hotfix_ entra por `develop`. Contrato e infraestrutura usam _trunk-based_ protegido.], [D04, D30.],
  [`Δ03`], [RNF-02 (_token_ com expiração máxima de 60 min).], [_Token_ de acesso de 15 min mais _refresh token_ rotativo de 7 dias, persistido.], [D21.],
  [`Δ04`], [RNF-19 e seção 9.1 (CORS restrito à origem do front).], [Front e API na mesma origem atrás de um proxy reverso; CORS não é habilitado. _Tokens_ em _cookies_ `HttpOnly` com `SameSite=Strict` e proteção CSRF.], [D21, D28.],
  [`Δ05`], [Modelo de dados (seis tabelas).], [Tabela técnica `refresh_token` (7ª). Colunas `versao` em `usuario`, `contrato`, `pagamento` e `despesa`; `deve_trocar_senha`, `falhas_login` e `bloqueado_ate` em `usuario`.], [D13, D21, D22.],
  [`Δ06`], [Dicionário de dados (`ENUM`, `TIMESTAMP`, `DECIMAL`).], [`ENUM` vira `VARCHAR` com `CHECK`; `TIMESTAMP` vira `TIMESTAMPTZ`; `DECIMAL(12,2)` é escrito `NUMERIC(12,2)` (sinônimo no PostgreSQL).], [D18, D19.],
  [`Δ07`], [Contrato da API (seção 10).], [Novos recursos: `POST /auth/refresh`, `POST /auth/logout`, `GET /auth/me` e `POST /usuarios/{id}/redefinicao-senha`. Campo `versao` nos recursos com concorrência otimista. Corpo de lista padronizado (@sec-convencoes-contrato).], [D13, D21, D22.],
  [`Δ08`], [RNF-10, RNF-11 e RNF-20.], [Metas revisadas para valores mensuráveis e realistas (@sec-rnf-revisados).], [D36.],
  [`Δ09`], [RNF-12 (arquitetura em camadas).], [Pacotes por módulo, com camadas dentro de cada módulo; regras verificadas por ArchUnit.], [D10.],
  [`Δ10`], [RNF-15 (portabilidade).], [Ambiente completo definido por Docker Compose no repositório de infraestrutura.], [D27.],
  [`Δ11`], [RN03 (arredondamento a 2 casas) e P5 (atraso derivado).], [Arredondamento `HALF_UP`; "hoje" calculado no fuso `America/Sao_Paulo` com `Clock` injetado.], [D40.],
  [`Δ12`], [Fora de escopo e P1.], [Mantém-se fora de escopo o envio de e-mail. A recuperação de senha é feita pelo administrador, que define uma senha temporária; a troca é obrigatória no primeiro acesso.], [D22.],
)

// ───────────────────────── 2. Arquitetura ─────────────────────────
= Direcionadores e visão geral da arquitetura

== Direcionadores arquiteturais
#quadro([Direcionadores arquiteturais e suas consequências.], (auto, 1fr, 1fr, 1fr),
  table.header[*\#*][*Direcionador*][*Origem*][*Consequência no design*],
  [1], [Facilidade de desenvolvimento e de prototipagem da interface.], [Objetivo do projeto; R7.], [React com Mantine; cliente e _mocks_ gerados do contrato; telas padronizadas de listagem, formulário e detalhe.],
  [2], [Reaproveitar tecnologia consolidada nas partes difíceis (interface, autenticação, migrações, TLS).], [Objetivo do projeto.], [Mantine; Spring Security com biblioteca Nimbus para JWT; Flyway; mapeamento manual; `openapi-typescript`/`openapi-fetch`; Caddy com certificados automáticos.],
  [3], [Integridade financeira.], [RN03 a RN07; RNF-04 e RNF-05.], [`NUMERIC(12,2)`, `CHECK`, transações atômicas, bloqueio otimista e teste automatizado de cada RN.],
  [4], [Escopo de dados por papel.], [RN10; RNF-03.], [RBAC no controlador e restrição por propriedade na consulta; recurso fora do escopo responde 404.],
  [5], [Quatro partes independentes.], [Decisão do stakeholder.], [Repositórios separados; contrato como fonte de verdade; artefatos versionados e publicados.],
  [6], [TLS em todos os cenários.], [Decisão do stakeholder.], [Proxy reverso com TLS; certificado local (mkcert) e ACME em produção.],
  [7], [Integração contínua e entrega reproduzível.], [Decisão do stakeholder.], [GitHub Actions; versões e _changelog_ automáticos; imagens no GHCR.],
  [8], [Prazo acadêmico e equipe de duas pessoas.], [R5.], [Preferência por escolhas convencionais e automação que reduza o custo de manter quatro repositórios.],
)

== Visão de contêineres
O sistema em execução é composto por cinco contêineres em um único _host_ Docker. Somente o proxy publica portas; o banco e o backend não são alcançáveis de fora (@sec-infra).

#figure(
  dg(
    spacing: (1.0cm, 0.8cm),
    node((0,1), [*Navegador*\ SPA React], name: <nav>, width: 2.3cm),
    node((1,1), [*Caddy*\ proxy reverso\ TLS], name: <px>, width: 2.3cm),
    node((2,0), [*front*\ Nginx\ (arquivos estáticos)], name: <fe>, width: 2.9cm),
    node((2,2), [*backend*\ Spring Boot\ `/api/v1`], name: <be>, width: 2.9cm),
    node((3,2), [*PostgreSQL*], name: <db>, shape: fletcher.shapes.cylinder, width: 2.3cm),
    node((3,3), [*backup*\ restic agendado], name: <bk>, width: 2.9cm),
    node(enclose: (<px>, <fe>, <be>, <db>, <bk>), stroke: 0.7pt + luma(90), inset: 10pt, snap: false, fill: luma(250)),
    edge(<nav>, <px>, "<|-|>", label: [HTTPS], label-side: left),
    edge(<px>, <fe>, "-|>", label: [`/`], label-side: left),
    edge(<px>, <be>, "-|>", label: [`/api/*`], label-side: right),
    edge(<be>, <db>, "<|-|>", label: [JDBC], label-side: left),
    edge(<bk>, <db>, "-|>", label: [dump], label-side: right),
  ),
  caption: [Visão de contêineres (nível 2 do modelo C4, BROWN, [s. d.]). O retângulo delimita o _host_ Docker.],
)

== Registro de decisões <sec-decisoes>
O quadro resume as decisões; as justificativas detalhadas estão nos capítulos seguintes. A coluna _Pergunta_ remete à numeração da quinta rodada (Q1 a Q42).

#quadro([Registro de decisões de design (ADR resumidos).], (auto, auto, 1.5fr, 1fr),
  table.header[*ID*][*Pergunta*][*Decisão*][*Alternativas descartadas*],
  [`D01`], [Q1], [O design cobre decisões, diagramas, modelo físico, plano de implantação e testes.], [Só ADRs.],
  [`D02`], [Q2], [Documento Typst em padrão ABNT, separado da especificação e referenciando-a.], [Novos capítulos na especificação.],
  [`D03`], [Q3, Q6], [Quatro repositórios no GitHub: `gcc188-api-contract`, `gcc188-backend`, `gcc188-infra` e `gcc188-front`. O custo de coordenação não limita a decisão.], [Repositório único.],
  [`D04`], [Q4], [Git Flow adaptado em backend e front; _trunk-based_ protegido em contrato e infraestrutura (@sec-ramos).], [Git Flow em todos; _trunk-based_ sem proteções.],
  [`D05`], [Q5], [O contrato é a fonte de compatibilidade; backend e front declaram a versão que implementam (@sec-compat).], [_Release train_ pelo repositório de infraestrutura.],
  [`D06`], [Q7], [Contrato escrito antes do código (_contract-first_) em OpenAPI.], [Gerar o contrato a partir do código (springdoc).],
  [`D07`], [Q8, Q9], [Pacotes publicados: Maven (DTOs e interfaces geradas, consumidos pelo backend) e npm (documento OpenAPI e tipos, consumidos pelo front).], [_Git submodule_; _download_ por tag no _build_.],
  [`D08`], [Q10], [Spectral, oasdiff, mock server do Scalar e Schemathesis; versionamento semântico estrito a partir da 1.0.0.], [Sem verificação automática de compatibilidade.],
  [`D09`], [Q11], [Java 25 (LTS) e Spring Boot 4.2.X (linha estável adotada, PD12).], [Java 21; Spring Boot 3.5 (fim do suporte aberto em 30 jun. 2026).],
  [`D10`], [Q12], [Pacotes por módulo, com camadas dentro de cada módulo.], [Camadas globais.],
  [`D11`], [Q13], [Spring Data Specifications para filtros; JPQL ou SQL nativo para relatórios.], [Querydsl.],
  [`D12`], [Q14], [Mapeamento manual (`paraResponse`) entre entidade e DTO; MapStruct não foi adotado (desvio registrado).], [MapStruct.],
  [`D13`], [Q15], [Bloqueio otimista (`@Version`).], [Bloqueio pessimista.],
  [`D14`], [Q16], [Spring Data Auditing para `criado_em`, `atualizado_em` e autor.], [Hibernate Envers.],
  [`D15`], [Q17], [Actuator, logs em JSON e identificador de correlação.], [Prometheus e traços distribuídos na v1.],
  [`D16`], [Q18], [PostgreSQL 18 em contêiner próprio (versão _major_ fixada em `versions.env`, PD11).], [MySQL ou MariaDB; H2.],
  [`D17`], [Q19], [Flyway. Administrador inicial criado no primeiro _boot_ a partir de variáveis de ambiente.], [Liquibase; Atlas.],
  [`D18`], [Q20], [`VARCHAR` com `CHECK` no lugar de `ENUM`.], [`ENUM` nativo.],
  [`D19`], [Q21], [`BIGINT` com _identity_ e `TIMESTAMPTZ`.], [UUID.],
  [`D20`], [Q22], [Testes de integração com Testcontainers.], [H2 em memória.],
  [`D21`], [Q23, Q24, Q25], [Autenticação própria com Spring Security: JWT de acesso (15 min) e _refresh token_ rotativo, ambos em _cookies_ `HttpOnly`.], [IdP externo; sessão no servidor; _token_ em memória.],
  [`D22`], [Q26], [Recuperação de senha por e-mail fora do escopo; o administrador redefine a senha (@sec-smtp).], [SMTP na v1.],
  [`D23`], [Q27], [React, TypeScript e Vite.], [PHP, Angular, Vue, react-admin.],
  [`D24`], [Q28], [Mantine 9 (incluindo `@mantine/form`) e TanStack Query; Orval, Zod e React Hook Form postergados (B4).], [MUI; shadcn/ui.],
  [`D25`], [Q29], [MSW (front) e mock server do Scalar (contrato) para prototipar sem backend.], [Dados fixos no código.],
  [`D26`], [Q30, Q39], [Vitest, Testing Library, MSW e `vitest-axe` no front; Playwright no sistema integrado; Lighthouse CI previsto para o marco M6.], [Somente testes manuais.],
  [`D27`], [Q31], [Somente Docker Compose agora, com configuração pronta para nuvem (@sec-nuvem).], [Implantação em nuvem na v1.],
  [`D28`], [Q32], [Mesma origem: `/` para o front e `/api` para o backend.], [Subdomínios com CORS.],
  [`D29`], [Q33], [TLS com mkcert (desenvolvimento) e ACME no Caddy (produção); terminação no proxy; `sslmode` do banco configurável.], [TLS ponta a ponta obrigatório.],
  [`D30`], [Q34], [`bootBuildImage` e GitHub Actions publicam no GHCR; versão, _tag_ e _changelog_ automáticos; `master` protegida (só `develop` para `master`).], [Dockerfile no backend; versão manual.],
  [`D31`], [Q35], [GitHub Secrets no CI e _secrets_ do Compose na execução; sem IaC além do Compose.], [Terraform ou Ansible.],
  [`D32`], [Q36], [GitHub Actions.], [GitLab CI.],
  [`D33`], [Q37], [lefthook e commitlint.], [pre-commit (Python); Husky.],
  [`D34`], [Q38, Q39], [As verificações previstas entram como bloqueio assim que configuradas (@sec-ci); exceções de segurança não bloqueantes estão indicadas na tabela.], [Verificações opcionais.],
  [`D35`], [Q40], [Somente integração contínua; publicação de imagens apenas em _release_.], [Implantação contínua.],
  [`D36`], [Q41], [RNF-10, RNF-11 e RNF-20 revisados (@sec-rnf-revisados).], [Manter as metas originais.],
  [`D37`], [Q42], [Backups em repositório restic criptografado com retenção 7/4/6, cópia externa opcional criptografada e testes de restauração; retenção de logs (@sec-backup).], [Sem backup.],
  [`D38`], [—], [JSON com campos em `snake_case`, iguais aos nomes de coluna (CA-02 e CA-09 já usam `taxa_valor`).], [`camelCase`.],
  [`D39`], [—], [Valores monetários no JSON como número decimal com duas casas; o front não faz aritmética monetária.], [Texto decimal.],
  [`D40`], [—], [Arredondamento `HALF_UP` com escala 2 (RN03, RN05); "hoje" calculado no fuso `America/Sao_Paulo` com `Clock` injetado.], [`HALF_EVEN`.],
  [`D41`], [—], [Eventos de domínio síncronos entre módulos (aprovação e cancelamento) e portas para consultas (encerramento).], [Chamadas diretas entre serviços.],
  [`D42`], [—], [Caddy como proxy reverso.], [Traefik; Nginx com certbot.],
)

// ───────────────────────── Modelo de domínio e diagramas de projeto ─────────────────────────
= Modelo de domínio e diagramas de projeto <sec-diagramas-projeto>

Este capítulo reúne os diagramas de projeto: o diagrama de classes do domínio, o diagrama de pacotes e os diagramas de sequência dos CRUDs exigidos pela disciplina. Os atributos e as multiplicidades vêm do Dicionário de dados e do DER da especificação, complementados pelas colunas acrescentadas em @sec-fisico.

== Diagrama de classes do domínio
#let cls(pos, nome, atributos, largura: 3.6cm) = node(
  pos,
  [
    #text(size: 8pt, weight: "bold")[#nome]
    #linebreak()
    #block(stroke: 0.4pt + luma(170), inset: 3pt, width: 100%)[
      #show raw: set text(size: 6.2pt)
      #text(size: 6.2pt)[
        #for a in atributos { raw(a); linebreak() }
      ]
    ]
  ],
  shape: fletcher.shapes.rect, stroke: 0.7pt, width: largura, name: label(nome),
)
#let rel-cls(a, b, ca, cb, lbl, ..opts) = (
  edge(a, b, "-", stroke: 0.8pt, label: text(size: 7pt, style: "italic", lbl), label-fill: true, ..opts),
  edge(a, b, "-", stroke: none, label: text(size: 7.5pt, weight: "bold", ca), label-pos: 0.1, label-side: left, label-sep: 3pt, ..opts),
  edge(a, b, "-", stroke: none, label: text(size: 7.5pt, weight: "bold", cb), label-pos: 0.9, label-side: left, label-sep: 3pt, ..opts),
)

#figure(
  dg(
    spacing: (1.5cm, 0.9cm),
    cls((1,0), "usuario", (
      "id", "nome", "email", "senha_hash", "papel", "ativo", "deve_trocar_senha",
      "falhas_login", "bloqueado_ate", "versao", "criado_em", "atualizado_em",
    )),
    cls((0,0), "cliente", (
      "id", "usuario_id", "nome", "documento", "telefone", "email_contato",
      "ativo", "criado_em", "atualizado_em",
    )),
    cls((2,0), "cooperado", (
      "id", "usuario_id", "matricula", "nome", "cpf", "telefone", "data_ingresso",
      "ativo", "criado_em", "atualizado_em",
    )),
    cls((1,1), "contrato", (
      "id", "cooperado_id", "cliente_id", "descricao", "valor_total", "modalidade",
      "num_parcelas", "dia_vencimento", "data_inicio", "data_fim", "taxa_tipo", "taxa_valor",
      "status", "motivo_reprovacao", "criado_por_id", "aprovado_por_id", "aprovado_em",
      "versao", "criado_em", "atualizado_em",
    )),
    cls((1,2), "pagamento", (
      "id", "contrato_id", "numero_parcela", "data_vencimento", "valor_bruto",
      "valor_taxa", "valor_liquido", "status", "data_baixa", "baixado_por_id", "data_repasse",
      "repassado_por_id", "observacao", "versao", "criado_em", "atualizado_em",
    )),
    cls((2,1), "despesa", (
      "id", "origem", "cooperado_id", "contrato_id", "categoria", "descricao",
      "valor", "data_despesa", "criado_em", "atualizado_em",
    )),
    // herança por papel (usuario.papel)
    edge(<cliente>, <usuario>, "--|>", label: text(size: 7pt, style: "italic")[herança], label-side: left, label-sep: 3pt),
    edge(<cooperado>, <usuario>, "--|>", label: text(size: 7pt, style: "italic")[herança], label-side: left, label-sep: 3pt),
    // associações (multiplicidades do DER)
    ..rel-cls(<usuario>, <cliente>, "1", "1", "acessa", bend: 35deg),
    ..rel-cls(<usuario>, <cooperado>, "1", "1", "acessa", bend: -35deg),
    ..rel-cls(<cliente>, <contrato>, "1", "1..*", "contrata"),
    ..rel-cls(<cooperado>, <contrato>, "1", "1..*", "executa"),
    ..rel-cls(<contrato>, <pagamento>, "1", "1..*", "gera"),
    ..rel-cls(<cooperado>, <despesa>, "0..1", "0..*", "origina"),
    ..rel-cls(<contrato>, <despesa>, "0..1", "0..*", "associa"),
  ),
  caption: [Diagrama de classes do domínio: atributos, associações, multiplicidades e herança por papel. PK/FK/UK conforme o Dicionário de dados.],
)

Herança de domínio; fisicamente implementada como FK 1:1 (`usuario_id` UK/NN em cliente e cooperado), conforme o Dicionário de dados. A especialização é determinada pelo valor de `usuario.papel` (`ADMINISTRADOR`, `FINANCEIRO`, `MOTORISTA` ou `CLIENTE`): somente `MOTORISTA` e `CLIENTE` possuem classe de especialização (RN14).

== Diagrama de pacotes
#figure(
  dg(
    spacing: (1.9cm, 0.45cm),
    // front
    node((0,0), [*front*], name: <pk-fe>, width: 2.2cm, fill: soft),
    node((0,1), [`app/`], name: <fe-app>, width: 2.2cm),
    node((0,2), [`features/`], name: <fe-fea>, width: 2.2cm),
    node((0,3), [`shared/`], name: <fe-shr>, width: 2.2cm),
    node((0,4), [`mocks/`], name: <fe-mck>, width: 2.2cm),
    node(enclose: (<pk-fe>, <fe-app>, <fe-fea>, <fe-shr>, <fe-mck>), stroke: 0.7pt + luma(90), inset: 8pt, snap: false, fill: luma(250)),
    // contrato
    node((1,0), [*api-contract*], name: <pk-ct>, width: 2.2cm, fill: soft),
    node((1,1), [`openapi/`], name: <ct-oas>, width: 2.2cm),
    node((1,2), [`ts/`], name: <ct-ts>, width: 2.2cm),
    node((1,3), [`java/`], name: <ct-jv>, width: 2.2cm),
    node(enclose: (<pk-ct>, <ct-oas>, <ct-ts>, <ct-jv>), stroke: 0.7pt + luma(90), inset: 8pt, snap: false, fill: luma(250)),
    // backend
    node((2,0), [*backend*], name: <pk-be>, width: 2.2cm, fill: soft),
    node((2,1), [`web/`], name: <be-web>, width: 2.2cm),
    node((2,2), [`service/`], name: <be-svc>, width: 2.2cm),
    node((2,3), [`persistence/`], name: <be-per>, width: 2.2cm),
    node((2,4), [`shared/`], name: <be-shr>, width: 2.2cm),
    node(enclose: (<pk-be>, <be-web>, <be-svc>, <be-per>, <be-shr>), stroke: 0.7pt + luma(90), inset: 8pt, snap: false, fill: luma(250)),
    // infra
    node((3,0), [*infra*], name: <pk-in>, width: 2.2cm, fill: soft),
    node((3,1), [`compose.yaml`], name: <in-cmp>, width: 2.2cm),
    node((3,2), [`caddy/`], name: <in-cad>, width: 2.2cm),
    node((3,3), [`backup/`], name: <in-bkp>, width: 2.2cm),
    node((3,4), [`observability/`], name: <in-obs>, width: 2.2cm),
    node(enclose: (<pk-in>, <in-cmp>, <in-cad>, <in-bkp>, <in-obs>), stroke: 0.7pt + luma(90), inset: 8pt, snap: false, fill: luma(250)),
    // dependências entre pacotes
    edge(<pk-fe>, <pk-ct>, "--|>", label: text(size: 6.8pt)[consome\ contrato], label-side: left, label-sep: 3pt),
    edge(<pk-be>, <pk-ct>, "--|>", label: text(size: 6.8pt)[implementa], label-side: right, label-sep: 3pt),
    edge(<pk-be>, <pk-in>, "--|>", label: text(size: 6.8pt)[artefato\ implantado], label-side: left, label-sep: 3pt),
    // dependências internas do backend
    edge(<be-web>, <be-svc>, "-|>"),
    edge(<be-svc>, <be-per>, "-|>"),
  ),
  caption: [Diagrama de pacotes: pastas do front, do backend, do contrato e da infraestrutura, com as dependências entre elas (regras A1 a A6).],
)

== Diagramas de sequência dos CRUDs
Os oito diagramas a seguir cobrem o CRUD de uma tabela (`usuario`, RF-USR-01 a RF-USR-04) e o CRUD que relaciona três ou mais tabelas (`contrato`, com `cooperado`, `cliente`, `usuario` e `pagamento`). Cada passo valida papel, escopo e estado (RN10, RN12). O diagrama de login e renovação de _token_ aparece em @sec-auth.

#figure(
  dg(
    spacing: (2.0cm, 0.8cm),
    node((0,0), [*Navegador (SPA)*], width: 2.8cm), node((1,0), [*API*], width: 1.8cm),
    node((2,0), [*Service*], width: 1.8cm), node((3,0), [*Banco*], width: 1.8cm),
    edge((0,0), (0,5), "--", ..life), edge((1,0), (1,5), "--", ..life),
    edge((2,0), (2,5), "--", ..life), edge((3,0), (3,5), "--", ..life),
    seq-msg(0, 1, 1, [1\. `POST /usuarios` (ADM)]),
    seq-msg(1, 2, 2, [2\. valida `uq_usuario_email` e papel]),
    seq-msg(2, 3, 3, [3\. `INSERT usuario`]),
    seq-msg(1, 0, 4, [4\. 201 Created], dashed: true),
  ),
  caption: [Sequência 1/8 — Cadastrar usuário (RF-USR-01; uma tabela).],
)

#figure(
  dg(
    spacing: (2.0cm, 0.8cm),
    node((0,0), [*Navegador (SPA)*], width: 2.8cm), node((1,0), [*API*], width: 1.8cm),
    node((2,0), [*Service*], width: 1.8cm), node((3,0), [*Banco*], width: 1.8cm),
    edge((0,0), (0,9), "--", ..life), edge((1,0), (1,9), "--", ..life),
    edge((2,0), (2,9), "--", ..life), edge((3,0), (3,9), "--", ..life),
    seq-msg(0, 1, 1, [1\. `GET /usuarios` (ADM)]),
    seq-msg(1, 2, 2, [2\. filtros papel e ativo; paginação]),
    seq-msg(2, 3, 3, [3\. `SELECT usuario` (paginado)]),
    seq-msg(1, 0, 4, [4\. 200 OK (lista)], dashed: true),
    seq-msg(0, 1, 5, [5\. `GET /usuarios/{id}` (ADM)]),
    seq-msg(1, 2, 6, [6\. consulta por identificador]),
    seq-msg(2, 3, 7, [7\. `SELECT usuario` por `id`]),
    seq-msg(1, 0, 8, [8\. 200 OK (usuário)], dashed: true),
  ),
  caption: [Sequência 2/8 — Consultar usuários (RF-USR-02; uma tabela).],
)

#figure(
  dg(
    spacing: (2.0cm, 0.8cm),
    node((0,0), [*Navegador (SPA)*], width: 2.8cm), node((1,0), [*API*], width: 1.8cm),
    node((2,0), [*Service*], width: 1.8cm), node((3,0), [*Banco*], width: 1.8cm),
    edge((0,0), (0,5), "--", ..life), edge((1,0), (1,5), "--", ..life),
    edge((2,0), (2,5), "--", ..life), edge((3,0), (3,5), "--", ..life),
    seq-msg(0, 1, 1, [1\. `PUT /usuarios/{id}` (ADM)]),
    seq-msg(1, 2, 2, [2\. valida dados e papel (RN14)]),
    seq-msg(2, 3, 3, [3\. `UPDATE usuario` com `versao`]),
    seq-msg(1, 0, 4, [4\. 200 OK], dashed: true),
  ),
  caption: [Sequência 3/8 — Alterar usuário (RF-USR-03; uma tabela).],
)

#figure(
  dg(
    spacing: (2.0cm, 0.8cm),
    node((0,0), [*Navegador (SPA)*], width: 2.8cm), node((1,0), [*API*], width: 1.8cm),
    node((2,0), [*Service*], width: 1.8cm), node((3,0), [*Banco*], width: 1.8cm),
    edge((0,0), (0,5), "--", ..life), edge((1,0), (1,5), "--", ..life),
    edge((2,0), (2,5), "--", ..life), edge((3,0), (3,5), "--", ..life),
    seq-msg(0, 1, 1, [1\. `PATCH /usuarios/{id}/situacao` (ADM)]),
    seq-msg(1, 2, 2, [2\. inativa o usuário (RN11)]),
    seq-msg(2, 3, 3, [3\. `UPDATE usuario` (`ativo` = falso)]),
    seq-msg(1, 0, 4, [4\. 200 OK], dashed: true),
  ),
  caption: [Sequência 4/8 — Excluir usuário, inativação lógica (RF-USR-04; uma tabela).],
)

#figure(
  dg(
    spacing: (2.0cm, 1.0cm),
    node((0,0), [*Motorista/Administrador*], width: 3.4cm), node((1,0), [*API*], width: 1.8cm),
    node((2,0), [*Service*], width: 1.8cm), node((3,0), [*Banco*], width: 1.8cm),
    edge((0,0), (0,6), "--", ..life), edge((1,0), (1,6), "--", ..life),
    edge((2,0), (2,6), "--", ..life), edge((3,0), (3,6), "--", ..life),
    seq-msg(0, 1, 1, [1\. `POST /contratos` (MOT, ADM)]),
    seq-msg(1, 2, 2, [2\. valida RN01–RN03 e RN13]),
    seq-msg(2, 3, 3, [3\. `SELECT cooperado`,\ `cliente` e `usuario` (criador)]),
    seq-msg(2, 3, 4, [4\. `INSERT contrato` (RASCUNHO)]),
    seq-msg(1, 0, 5, [5\. 201 Created], dashed: true),
  ),
  caption: [Sequência 5/8 — Criar contrato (RF-CTR-01; várias tabelas).],
)

#figure(
  dg(
    spacing: (2.0cm, 1.0cm),
    node((0,0), [*Navegador (SPA)*], width: 3.4cm), node((1,0), [*API*], width: 1.8cm),
    node((2,0), [*Service*], width: 1.8cm), node((3,0), [*Banco*], width: 1.8cm),
    edge((0,0), (0,5), "--", ..life), edge((1,0), (1,5), "--", ..life),
    edge((2,0), (2,5), "--", ..life), edge((3,0), (3,5), "--", ..life),
    seq-msg(0, 1, 1, [1\. `GET /contratos/{id}`]),
    seq-msg(1, 2, 2, [2\. aplica o escopo do papel (RN10)]),
    seq-msg(2, 3, 3, [3\. `SELECT contrato` com JOIN em\ `cooperado`, `cliente` e `pagamento`]),
    seq-msg(1, 0, 4, [4\. 200 OK], dashed: true),
  ),
  caption: [Sequência 6/8 — Consultar contrato (RF-CTR-09; várias tabelas).],
)

#figure(
  dg(
    spacing: (2.0cm, 1.0cm),
    node((0,0), [*Motorista/Administrador*], width: 3.4cm), node((1,0), [*API*], width: 1.8cm),
    node((2,0), [*Service*], width: 1.8cm), node((3,0), [*Banco*], width: 1.8cm),
    edge((0,0), (0,5), "--", ..life), edge((1,0), (1,5), "--", ..life),
    edge((2,0), (2,5), "--", ..life), edge((3,0), (3,5), "--", ..life),
    seq-msg(0, 1, 1, [1\. `PUT /contratos/{id}` (MOT, ADM)]),
    seq-msg(1, 2, 2, [2\. só em RASCUNHO (RN12)]),
    seq-msg(2, 3, 3, [3\. `UPDATE contrato`, grava\ `versao` e `atualizado_em`]),
    seq-msg(1, 0, 4, [4\. 200 OK], dashed: true),
  ),
  caption: [Sequência 7/8 — Alterar contrato (RF-CTR-02; várias tabelas).],
)

#figure(
  dg(
    spacing: (2.0cm, 1.0cm),
    node((0,0), [*Motorista/Administrador*], width: 3.4cm), node((1,0), [*API*], width: 1.8cm),
    node((2,0), [*Service*], width: 1.8cm), node((3,0), [*Banco*], width: 1.8cm),
    edge((0,0), (0,6), "--", ..life), edge((1,0), (1,6), "--", ..life),
    edge((2,0), (2,6), "--", ..life), edge((3,0), (3,6), "--", ..life),
    seq-msg(0, 1, 1, [1\. `DELETE /contratos/{id}` (MOT, ADM)]),
    seq-msg(1, 2, 2, [2\. só em RASCUNHO (RN11, RN12)]),
    seq-msg(2, 3, 3, [3\. `SELECT pagamento` (ausência)]),
    seq-msg(2, 3, 4, [4\. `DELETE contrato`]),
    seq-msg(1, 0, 5, [5\. 204 No Content], dashed: true),
  ),
  caption: [Sequência 8/8 — Excluir contrato (RF-CTR-10; várias tabelas).],
)

// ───────────────────────── 3. Repositórios e processo ─────────────────────────
= Repositórios, ramificação e versionamento

== Os quatro repositórios <sec-repos>
Cada parte do sistema tem ciclo de vida, ferramentas e verificações próprios; por isso vive em repositório separado (D03). A dependência entre eles é sempre mediada por *artefatos versionados* (pacotes e imagens), nunca por código copiado.

#quadro([Repositórios, responsabilidades e artefatos publicados.], (auto, 1fr, 1fr, 1fr),
  table.header[*Repositório*][*Responsabilidade*][*Conteúdo principal*][*Artefato publicado*],
  [`gcc188-api-contract`], [Fonte de verdade da API: recursos, esquemas, erros e segurança.], [Documento OpenAPI 3.1, regras Spectral, projeto de geração Java e empacotamento TypeScript.], [Pacote Maven (DTOs e interfaces) e pacote npm (documento e tipos), ambos no GitHub Packages.],
  [`gcc188-backend`], [Implementa o contrato: regras de negócio, persistência, segurança.], [Aplicação Spring Boot, migrações Flyway, testes.], [Imagem OCI `ghcr.io/gcc188-cooperativa/gcc188-backend`.],
  [`gcc188-front`], [Interface web (SPA) por papel.], [Aplicação React, mocks MSW, testes.], [Imagem OCI `ghcr.io/gcc188-cooperativa/gcc188-front` (Nginx com arquivos estáticos).],
  [`gcc188-infra`], [Ambiente executável do sistema completo.], [Compose, Caddyfile, _scripts_ de backup, testes ponta a ponta, perfil opcional de observabilidade.], [Nenhum artefato de _runtime_; _tags_ marcam conjuntos de versões testados.],
)

Além desses quatro repositórios de produto, `gcc188-docs` é o repositório âncora da documentação (requisitos, design, padrões e protótipo), fora da cadeia de artefatos executáveis.

#figure(
  dg(
    spacing: (0.5cm, 0.9cm),
    node((0,1), [*api-contract*\ OpenAPI], name: <ct>, width: 2.6cm),
    node((1,0), [*Pacote Maven*\ DTOs e interfaces], name: <mv>, width: 2.9cm),
    node((1,2), [*Pacote npm*\ documento e tipos], name: <np>, width: 2.9cm),
    node((2,0), [*backend*], name: <be>, width: 2.3cm),
    node((2,2), [*front*], name: <fe>, width: 2.3cm),
    node((3,1), [*GHCR*\ imagens OCI], name: <gh>, width: 2.4cm),
    node((4,1), [*infra*\ Compose], name: <in>, width: 2.3cm),
    edge(<ct>, <mv>, "-|>", label: [_release_], label-side: left),
    edge(<ct>, <np>, "-|>", label: [_release_], label-side: right),
    edge(<mv>, <be>, "-|>"), edge(<np>, <fe>, "-|>"),
    edge(<be>, <gh>, "-|>", label: [_release_], label-side: left),
    edge(<fe>, <gh>, "-|>", label: [_release_], label-side: right),
    edge(<gh>, <in>, "-|>", label: [`pull`], label-side: left),
  ),
  caption: [Cadeia de artefatos entre os repositórios.],
)

== Estratégia de ramificação por repositório <sec-ramos>
O stakeholder perguntou se o desenvolvimento em tronco único (_trunk-based_) não seria simplório e sujeito a problemas. A preocupação procede para a forma ingênua (_commits_ diretos, sem verificação obrigatória, ramos longos). Já a forma disciplinada, com ramos de vida curta, integração contínua obrigatória e revisão, é associada a equipes de alto desempenho (FORSGREN; HUMBLE; KIM, 2018). A decisão (D04) é usar essa forma disciplinada onde o repositório não precisa de uma área de estabilização, e manter o Git Flow onde há aplicação executável cujo conjunto de funcionalidades se estabiliza antes da entrega.

#quadro([Modelo de ramos por repositório.], (auto, auto, 1fr),
  table.header[*Repositório*][*Modelo*][*Regras*],
  [`gcc188-backend`, `gcc188-front`], [Git Flow adaptado], [Ramos de longa vida: `master` e `develop`. Ramos curtos: `feat/*`, `fix/*`, `docs/*`, `chore/*`, `ci/*`, `test/*` e `hotfix/*` (o prefixo `feature/*` não é usado), todos criados a partir de `develop` e integrados nela por PR (_squash_, título no padrão _Conventional Commits_). A promoção é um PR de `develop` para `master` (_merge commit_). _Hotfix_ entra por `develop` em PR de urgência e é promovido em seguida.],
  [`gcc188-api-contract`, `gcc188-infra`], [_Trunk-based_ protegido], [Um único ramo de longa vida, `master`. Ramos curtos (`feat/*`, `fix/*`) com vida de até dois dias úteis, integrados por PR com revisão e verificações obrigatórias. No contrato, a verificação de compatibilidade (oasdiff) funciona como rede de segurança adicional, pois um erro se propaga ao backend e ao front.],
)

Por que não usar Git Flow nos quatro: contrato e infraestrutura não têm uma "versão em estabilização" separada do desenvolvimento, e o ramo `develop` seria apenas um espelho de `master`. Por que não _trunk-based_ nos dois principais: o stakeholder pediu `master` somente com PR vindo de `develop` (D30), o que pressupõe o ramo de integração.

== Proteções de ramo <sec-protecoes>
#quadro([Regras de proteção (configuração do GitHub e _workflows_).], (auto, 1fr),
  table.header[*Ramo*][*Regras*],
  [`master` (backend, front)], [PR obrigatório; origem somente `develop` ou o ramo do PR de release (verificação `source-branch-guard`); verificações de status obrigatórias; um revisor que não seja o autor (ou 0 na exceção de autor único, abaixo); conversas resolvidas; ramo atualizado; sem _push_ direto, sem _force-push_, sem exclusão; vale também para administradores.],
  [`develop` (backend, front)], [PR obrigatório; verificações obrigatórias; um revisor (ou 0 na exceção de autor único, abaixo); sem _force-push_; _squash merge_ para ramos de trabalho.],
  [`master` (contrato, infra)], [PR obrigatório; verificações obrigatórias; um revisor (ou 0 na exceção de autor único, abaixo); histórico linear (_squash merge_); sem _push_ direto.],
  [_Tags_ `v*`], [Criadas apenas pelo _workflow_ de release; _tags_ protegidas contra alteração.],
)

*Exceção de revisão (C2).* Enquanto houver um único autor humano com permissão de escrita, as proteções exigem 0 revisores aprovadores, porque o GitHub não permite que o autor aprove o próprio PR; quando houver uma segunda pessoa com escrita, a proteção volta a exigir 1 revisor. A exceção está registrada no `CONTRIBUTING.md` da organização.

== Commits, versão e _changelog_ automáticos
Os _commits_ seguem o _Conventional Commits_ (CONVENTIONAL COMMITS, [s. d.]) com o módulo como escopo e o requisito entre parênteses, por exemplo `feat(contratos): aprovar contrato e gerar pagamentos (RF-CTR-04)`. Um _workflow_ valida o título de cada PR e as mensagens (commitlint).

A versão, o _changelog_, a _tag_ e a _release_ são gerados pelo Release Please (GOOGLEAPIS, [s. d.]), que lê os _commits_ integrados em `master`:

- cada _push_ em `master` abre ou atualiza um *PR de release* contendo o aumento de versão e o `CHANGELOG.md`;
- o PR é aprovado como qualquer outro; ao ser integrado, o _workflow_ cria a _tag_ `vX.Y.Z` e a _release_ no GitHub, conforme o versionamento semântico (PRESTON-WERNER, 2013);
- a publicação do artefato (imagem ou pacote) é disparada pela _release_ publicada;
- um _workflow_ abre automaticamente o PR de retorno `master` → `develop` para levar o aumento de versão e o _changelog_ de volta (somente backend e front);
- antes da 1.0.0, `feat` incrementa a versão _minor_ e mudança incompatível não exige _major_ (`bump-minor-pre-major`).

#codigo([Configuração mínima do Release Please no backend (`release-please-config.json`) e marcação da versão em `gradle.properties`.], ```json
{
  "$schema": "https://raw.githubusercontent.com/googleapis/release-please/main/schemas/config.json",
  "release-type": "simple",
  "bump-minor-pre-major": true,
  "packages": {
    ".": {
      "package-name": "gcc188-backend",
      "changelog-path": "CHANGELOG.md",
      "extra-files": ["gradle.properties"]
    }
  }
}
```)

#codigo([Trecho de `gradle.properties` com a marcação lida pelo Release Please.], ```properties
# x-release-please-start-version
version=0.1.0
# x-release-please-end
```)

#figure(
  dg(
    spacing: (0.35cm, 0.9cm),
    node((0,0), [*feat/\**\ ou `fix/*`], name: <ft>, width: 2.2cm),
    node((1,0), [*develop*\ PR + CI\ (_squash_)], name: <dv>, width: 2.2cm),
    node((2,0), [*master*\ PR + CI\ (_merge commit_)], name: <ms>, width: 2.4cm),
    node((3,0), [*PR de release*\ versão e\ _changelog_], name: <pr>, width: 2.4cm),
    node((4,0), [*Tag e release*\ `vX.Y.Z`], name: <tg>, width: 2.4cm),
    node((4,1), [*GHCR*\ imagem `X.Y.Z`], name: <gh>, width: 2.4cm),
    edge(<ft>, <dv>, "-|>"), edge(<dv>, <ms>, "-|>"),
    edge(<ms>, <pr>, "-|>"), edge(<pr>, <tg>, "-|>"), edge(<tg>, <gh>, "-|>"),
    edge(<tg>, (4,-1), (1,-1), <dv>, "--|>", label: [PR de retorno `master` → `develop`], label-side: right),
  ),
  caption: [Fluxo de entrega no backend e no front.],
)

== Compatibilidade entre repositórios <sec-compat>
O contrato é a fonte de compatibilidade (D05):

- o backend declara a versão do pacote Maven do contrato em `gradle/libs.versions.toml`; o front declara a do pacote npm em `package.json`;
- dentro da mesma versão _major_ do contrato, o front funciona com qualquer versão _minor_ igual ou superior à que declara, porque mudanças compatíveis só adicionam recursos e campos;
- a promoção de uma nova versão _major_ exige PRs coordenados no backend e no front, com período de convivência (@sec-evolucao);
- o repositório de infraestrutura fixa, em `versions.env`, o conjunto de versões de imagens que passou nos testes ponta a ponta; uma _tag_ de infraestrutura equivale a "um sistema que funciona".

// ───────────────────────── 4. Contrato ─────────────────────────
= Contrato da API (`gcc188-api-contract`)

== Estrutura do repositório
#codigo([Estrutura de diretórios do repositório do contrato.], ```text
gcc188-api-contract/
├── openapi/
│   ├── openapi.yaml           # ponto de entrada: info, servers, security, tags
│   ├── paths/                 # um arquivo por recurso (usuarios.yaml, contratos.yaml, ...)
│   └── components/
│       ├── schemas/           # DTOs e enumerações
│       ├── parameters/        # page, size, sort e filtros comuns
│       ├── responses/         # 400, 401, 403, 404, 409 e 422 (application/problem+json)
│       └── examples/          # exemplos usados pelo mock server do Scalar e pelo MSW
├── java/                      # projeto Gradle: gera e publica DTOs e interfaces
├── ts/                        # empacota o documento e gera tipos TypeScript
├── .spectral.yaml             # regras de estilo do contrato
├── release-please-config.json
└── .github/workflows/
```)

== Convenções do contrato <sec-convencoes-contrato>
O contrato mantém as convenções da seção 10.1 da especificação (base `/api/v1`, comandos de transição por `POST` em sub-recurso, códigos 200, 201, 204, 400, 401, 403, 404, 409 e 422) e acrescenta as seguintes:

#quadro([Convenções adicionais do contrato.], (auto, 1fr),
  table.header[*Tema*][*Convenção*],
  [Versão do formato], [OpenAPI 3.1. Um arquivo por recurso em `paths/`; esquemas reutilizáveis em `components/`.],
  [Nomes (D38)], [Campos JSON em `snake_case`, iguais às colunas (`taxa_valor`, `cooperado_id`). `operationId` em `camelCase` com verbo e recurso (`aprovarContrato`). Uma _tag_ por módulo.],
  [Valores monetários (D39)], [Número decimal com duas casas (`multipleOf: 0.01`). O front não soma nem multiplica valores; exibe os valores calculados pela API.],
  [Datas], [`date` (AAAA-MM-DD) para vencimentos e vigência; `date-time` em UTC para instantes (RNF-14).],
  [Enumerações], [Textos em maiúsculas, iguais aos valores do banco (`PENDENTE_APROVACAO`).],
  [Lista paginada], [Corpo `{ content, page, size, total_elements, total_pages }`. Parâmetros `page` (inicia em 0), `size` (padrão 20, máximo 100) e `sort` (somente campos declarados no contrato).],
  [Erros], [`application/problem+json` conforme a RFC 9457 (NOTTINGHAM; WILDE; DALAL, 2023), com extensões `campos_invalidos` (lista de `campo` e `mensagem`), `codigo_regra` (por exemplo `RN06`) e `correlation_id`.],
  [Segurança], [Esquema `cookieAuth` (_cookie_ `ACCESS_TOKEN`). Requisições de escrita exigem o cabeçalho `X-XSRF-TOKEN` (@sec-auth). `POST /auth/login` e `POST /auth/refresh` são públicos.],
  [Concorrência (D13)], [`versao` presente nas leituras de usuário, contrato, pagamento e despesa; obrigatório em `PUT`. Divergência responde 409.],
  [Exemplos], [Todo recurso e todo erro têm ao menos um exemplo; os exemplos alimentam o mock server do Scalar e o MSW.],
)

Os recursos novos em relação à seção 10.2 da especificação são: `POST /auth/refresh` (renova o par de _cookies_), `POST /auth/logout` (revoga o _refresh token_), `GET /auth/me` (usuário, papel e vínculo, necessário porque o _token_ não é legível pelo navegador) e `POST /usuarios/{id}/redefinicao-senha` (administrador define senha temporária).

== Geração e publicação de artefatos
A geração acontece no repositório do contrato e os resultados são publicados como pacotes (D07). O backend e o front não geram DTOs a partir de arquivos copiados.

#quadro([Artefatos gerados e publicados pelo contrato.], (auto, 1fr, 1fr),
  table.header[*Pacote*][*Conteúdo e geração*][*Consumo*],
  [Maven `br.ufla.gcc188:cooperativa-api-contract`], [Gerador `spring` do OpenAPI Generator em modo somente interfaces (`interfaceOnly`), com `useSpringBoot4` e `useJackson3` (opções disponíveis desde a versão 7.16.0 do gerador). Produz DTOs e uma interface por _tag_ (`ContratosApi`, ...).], [O backend implementa as interfaces nos controladores; o compilador acusa qualquer divergência com o contrato.],
  [npm `@gcc188-cooperativa/api-contract`], [Documento OpenAPI empacotado em um só arquivo (_bundle_) e tipos TypeScript.], [O front gera, em seu próprio repositório, `src/shared/api/schema.d.ts` com `openapi-typescript` e consome os tipos com `openapi-fetch` (@sec-front-dados).],
)

Essa divisão evita acoplar o contrato à biblioteca de dados do front: o contrato publica o documento; cada consumidor gera o que precisa. A leitura de pacotes do GitHub Packages exige um _token_ mesmo em repositórios públicos; no CI, o `GITHUB_TOKEN` basta, e no computador de desenvolvimento é preciso um _token_ pessoal com permissão de leitura de pacotes (PD02).

== Verificações do contrato <sec-verif-contrato>
#quadro([Verificações automáticas no repositório do contrato (bloqueiam o PR).], (auto, 1fr),
  table.header[*Verificação*][*O que garante*],
  [Spectral (`lint`)], [Estilo e completude: `operationId` único, exemplos presentes, descrições, códigos de erro declarados.],
  [oasdiff (`breaking`)], [Compara com a última _tag_ e falha em mudança incompatível, salvo se o PR declara `!` no _commit_ e o aumento _major_ for compatível com a política (@sec-evolucao).],
  [Geração Java], [O projeto `java/` compila com o gerador configurado.],
  [Tipos TypeScript], [O pacote `ts/` passa em `tsc --noEmit`.],
  [Mock server do Scalar (`mock-smoke`)], [O servidor de _mock_ sobe e as respostas exemplificadas validam contra seus esquemas.],
  [Prettier e `lint` de YAML], [Formatação uniforme.],
)

O teste de contrato contra a implementação (Schemathesis) roda no CI do backend, que é onde a aplicação existe (@sec-ci).

== Evolução e compatibilidade <sec-evolucao>
- *Antes da 1.0.0:* mudanças incompatíveis são permitidas, com aumento _minor_, e comunicadas no _changelog_.
- *A partir da 1.0.0:* adicionar recurso, campo opcional ou valor de resposta é _minor_; correção de documentação é _patch_; remover ou renomear campo, tornar campo obrigatório ou mudar tipo é _major_.
- *Remoção:* o elemento é marcado `deprecated: true` por ao menos uma versão _minor_ antes de ser removido na _major_ seguinte; o front deixa de usá-lo antes da remoção.

// ───────────────────────── 5. Backend ─────────────────────────
= Backend (`gcc188-backend`)

== Stack
#quadro([Stack do backend.], (auto, 1fr, 1fr),
  table.header[*Componente*][*Escolha*][*Observação*],
  [Linguagem], [Java 25 (LTS), com _toolchain_ do Gradle.], [D09. Distribuição Eclipse Temurin no CI e na imagem.],
  [_Build_], [Gradle 9.9.X com Kotlin DSL, catálogo de versões (`libs.versions.toml`) e _wrapper_ versionado.], [Spring Boot 4 oferece suporte ao Gradle 9.],
  [Framework], [Spring Boot 4.2.X (Spring Framework 7, Jakarta EE 11, Jackson 3).], [Linha estável fixada no catálogo de versões (`libs.versions.toml`) e confirmada em PD12.],
  [Web], [Spring MVC.], [Controladores implementam as interfaces geradas do contrato.],
  [Segurança], [Spring Security 7 com Nimbus JOSE (JWT).], [Sem implementação própria de criptografia (@sec-auth).],
  [Persistência], [Spring Data JPA, Hibernate ORM, HikariCP e driver PostgreSQL.], [`open-in-view` desativado; `ddl-auto=validate`.],
  [Migrações], [Flyway com o módulo do PostgreSQL.], [@sec-flyway.],
  [Validação], [Jakarta Bean Validation (Hibernate Validator), com `@CPF` e `@CNPJ`.], [Valida o formato; unicidade é regra de serviço e restrição de banco.],
  [Mapeamento], [Manual (`paraResponse`).], [D12. MapStruct não foi adotado; entidade para DTO e DTO para comando manualmente.],
  [Observabilidade], [Actuator, Micrometer e _logs_ estruturados em JSON.], [D15.],
  [Testes], [JUnit Jupiter, AssertJ, Mockito, Spring Security Test, Testcontainers (PostgreSQL), ArchUnit e JaCoCo.], [D20.],
  [Qualidade], [Sem Spotless/Checkstyle no build; JaCoCo exige 95% de instruções e linhas no `check`.], [Acima do mínimo do RNF-11; formatação e revisão em PR.],
  [Imagem], [`bootBuildImage` (Cloud Native Buildpacks), usuário sem privilégio.], [D30. Jib é a alternativa se o tempo de _build_ incomodar.],
)

== Módulos e camadas <sec-modulos>
O código é organizado por *módulo de negócio*; dentro de cada módulo, as camadas da seção 9.1 da especificação são mantidas (D10, Δ09). A regra da especificação continua valendo: regras de negócio residem somente na camada de serviço.

#codigo([Estrutura de pacotes do backend (pacote base adotado, PD03).], ```text
br.ufla.cooperativa
├── CooperativaApplication
├── shared/            # erros (ProblemDetail), paginação, Clock, auditoria, escopo do usuário
├── auth/              # login, refresh, logout, JWT, CSRF, política de senha
├── usuarios/
├── cooperados/
├── clientes/
├── contratos/         # máquina de estados, cálculo de taxa
├── pagamentos/        # cronograma, baixa, repasse, estorno
├── despesas/
└── relatorios/        # extrato, resumo, inadimplência, painel (somente leitura)
    └── (em cada módulo) web/  service/  persistence/
```)

#quadro([Responsabilidade das camadas dentro de um módulo.], (auto, 1fr),
  table.header[*Pacote*][*Conteúdo*],
  [`web`], [Controladores que implementam as interfaces geradas; mapeadores manuais (`paraResponse`); `@PreAuthorize` por papel. Não contêm regra de negócio e não acessam `persistence`.],
  [`service`], [Casos de uso, regras RN, transações (`@Transactional`), máquina de estados, publicação de eventos de domínio. Recebe o ator (usuário, papel, vínculo) como parâmetro.],
  [`persistence`], [Entidades JPA, repositórios Spring Data, `Specification` de filtro e de escopo.],
)

*Comunicação entre módulos* (D41). Para evitar ciclos, dois mecanismos são usados:

- *Eventos de domínio síncronos* (`ApplicationEventPublisher`), executados dentro da transação de quem publica. Exemplo: ao aprovar um contrato, `contratos` publica `ContratoAprovado`; `pagamentos` gera o cronograma na mesma transação (RF-CTR-04, RNF-05). O cancelamento segue o mesmo caminho (RN06).
- *Portas* (interfaces definidas no módulo consumidor e implementadas por outro). Exemplo: o encerramento consulta a porta `PendenciasFinanceiras`, declarada em `contratos` e implementada em `pagamentos` (RN06).

#quadro([Regras de arquitetura verificadas com ArchUnit (falham o CI).], (auto, 1fr, auto),
  table.header[*\#*][*Regra*][*Origem*],
  [A1], [`web` não depende de `persistence`.], [RNF-12],
  [A2], [Classes em `web` e `persistence` não contêm lógica de regra de negócio: somente `service` acessa `Clock` e executa transições de estado.], [RNF-12],
  [A3], [Não há ciclos entre módulos.], [D10],
  [A4], [Não verificada por ArchUnit: entidades JPA de módulos distintos associam-se diretamente (desvio registrado no README do backend).], [D41],
  [A5], [É proibido `Instant.now()`, `LocalDate.now()` e `System.currentTimeMillis()` sem `Clock`.], [D40],
  [A6], [Entidades JPA não são retornadas por controladores.], [RNF-03],
)

== Regras de negócio, transações e concorrência <sec-rn-componentes>
#quadro([Onde cada regra de negócio é aplicada e verificada.], (auto, 1fr, 1fr),
  table.header[*Regra*][*Componente*][*Verificação*],
  [RN02, RN03], [`TaxaCalculadora` em `contratos.service`; `CHECK` no banco.], [Teste unitário com tabela de casos (percentual e fixo; taxa maior que o bruto).],
  [RN05], [`CronogramaPagamentos` em `pagamentos.service`; resíduo de arredondamento na última parcela.], [Teste unitário e propriedade "soma das parcelas é igual ao total" (CA-01).],
  [RN06, RN07], [`PagamentoService` e `ContratoService`; transições por tabela de estados.], [Teste de integração (CA-03, CA-07).],
  [RN08], [`DespesaService`; `CHECK` condicional no banco.], [Teste de integração (CA-06).],
  [RN10], [`EscopoDoUsuario` em `shared`: gera a `Specification` que restringe por Cooperado ou Cliente.], [Teste de integração (CA-04) e teste parametrizado da matriz de permissões.],
  [RN11], [Serviços de cadastro: inativação em vez de exclusão; sem método de exclusão em pagamento.], [Teste de integração.],
  [RN12], [`ContratoEstados`: mapa de transições permitidas por estado e papel; quem elabora não aprova.], [Teste unitário exaustivo das transições (CA-05).],
  [RN14], [`CooperadoService` e `ClienteService`: criação do usuário e do vínculo em uma transação.], [Teste de integração (falha parcial desfaz tudo).],
  [RN15], [Serviços de aprovação, baixa e repasse gravam o ator e o instante.], [Teste de integração.],
)

*Transações.* Cada método público de serviço que escreve é `@Transactional`; consultas são `@Transactional(readOnly = true)`. Aprovação, cancelamento e cadastro com usuário são atômicos (RNF-05).

*Concorrência otimista* (D13, FOWLER, 2002). Entidades com disputa possível (`Usuario`, `Contrato`, `Pagamento`, `Despesa`) têm coluna `versao` mapeada com `@Version`. Dois casos distintos:

- *Atualização concorrente* (PUT): o DTO carrega `versao`; se difere da gravada, o serviço responde 409 sem alterar o registro.
- *Comando concorrente* (baixa, repasse, aprovação): a segunda execução encontra o estado já alterado e responde 409 pela validação da transição (RN12, RN04); se as duas leem o mesmo estado ao mesmo tempo, a falha de versão do Hibernate é traduzida também em 409.

== Persistência
- *Filtros e escopo* (D11): cada recurso tem uma `Specification` de filtro (parâmetros da consulta) combinada por `and` com a de escopo (RN10). Como a restrição de escopo faz parte da consulta, um registro de outro Cooperado simplesmente não é encontrado e a resposta é 404 (RNF-03).
- *Ordenação:* `sort` aceita apenas campos de uma lista permitida por recurso; qualquer outro valor responde 400. O tamanho máximo de página é 100 (RNF-08).
- *Relatórios:* consultas JPQL ou SQL nativo com projeções para DTOs, em transação somente leitura, no módulo `relatorios`. A inadimplência considera pagamentos `PREVISTO` com vencimento entre `data_inicio` e `data_fim` (inclusive) e anterior a hoje, agrupados por Cliente e por Cooperado (RF-REL-03).
- *Desempenho:* associações `LAZY`; carga de detalhe com `EntityGraph`; `default_batch_fetch_size` para evitar o problema N+1.
- *Auditoria* (D14): `AuditingEntityListener` preenche `criado_em` e `atualizado_em`; `criado_por_id` do contrato e `registrado_por_id` da despesa usam o `AuditorAware` do usuário autenticado. Aprovação, baixa e repasse gravam explicitamente o ator e o instante (RN15).
- *Identificadores:* `GenerationType.IDENTITY`. Como o volume de inserções por transação é pequeno (no máximo as parcelas de um contrato), a perda de _batch_ de inserção é irrelevante.

== Tratamento de erros
Um `@RestControllerAdvice` traduz exceções em `ProblemDetail` (RFC 9457) com `application/problem+json`, preenchendo `correlation_id` e, quando aplicável, `campos_invalidos` e `codigo_regra`.

#quadro([Tradução de exceções em respostas HTTP.], (auto, auto, 1fr),
  table.header[*Situação*][*Status*][*Observação*],
  [Corpo malformado ou campo com formato inválido (Bean Validation).], [400], [`campos_invalidos` lista cada campo.],
  [Regra de negócio violada (`RegraNegocioException`).], [422], [`codigo_regra` (por exemplo `RN03`) e o campo envolvido (CA-02, CA-06).],
  [Transição de estado inválida; divergência de versão; unicidade violada.], [409], [Unicidade (e-mail, CPF, matrícula, documento) informa o campo.],
  [Não autenticado.], [401], [Sem cabeçalho `WWW-Authenticate`, pois a autenticação é por _cookie_.],
  [Papel sem permissão (`AccessDeniedException`).], [403], [Mensagem genérica.],
  [Recurso inexistente ou fora do escopo.], [404], [Indistinguível de inexistente (RN10).],
  [Falha inesperada.], [500], [Sem detalhes técnicos; o `correlation_id` permite achar o registro no _log_.],
)

== Tempo, moeda e arredondamento
- *Instantes* em `Instant` (UTC) e persistidos em `TIMESTAMPTZ`; `hibernate.jdbc.time_zone=UTC`.
- *Datas de negócio* (vencimento, vigência) em `LocalDate`, sem fuso, e trafegadas como texto AAAA-MM-DD.
- *"Hoje"* (D40): obtido de um `Clock` injetado, no fuso `America/Sao_Paulo`; o atraso (P5) compara `data_vencimento` com essa data. Os testes usam relógio fixo.
- *Dinheiro:* `BigDecimal` com escala 2 e `RoundingMode.HALF_UP` (D40); nunca `double`.

== Observabilidade <sec-obs>
- *Actuator* em porta de gerenciamento separada (8081), não roteada pelo proxy. Expostos: `health` (com _probes_ de _liveness_ e _readiness_), `info` e `metrics`. A porta não é publicada pelo Compose.
- *Logs* em JSON na saída padrão, usando o suporte a _logging_ estruturado do Spring Boot. Cada linha inclui `correlation_id`, método, rota (modelo, não o caminho com identificadores), status, duração e `usuario_id`.
- *Correlação:* um filtro lê `X-Request-Id` (gerado pelo proxy ou, na falta, pelo backend), coloca o valor no MDC, devolve-o na resposta e o repete no corpo de erro.
- *Privacidade* (RNF-25): senhas, _tokens_, CPF, CNPJ, e-mail e telefone não são registrados em _log_; corpos de requisição não são registrados.

== Configuração
O backend segue o fator III dos 12 fatores (WIGGINS, 2017): configuração por ambiente, imagem única. Perfis `dev`, `test` e `prod`; _secrets_ lidos de arquivos em `/run/secrets/` por `spring.config.import=optional:configtree:/run/secrets/`.

#quadro([Variáveis e _secrets_ principais.], (auto, 1fr, auto),
  table.header[*Propriedade*][*Finalidade*][*Tipo*],
  [`spring.datasource.url`], [URL JDBC; inclui `sslmode` quando o banco é remoto.], [Variável],
  [`spring.datasource.username`, `spring.datasource.password`], [Credenciais do banco.], [_Secret_],
  [`app.auth.jwt-secret`], [Chave HMAC (256 bits ou mais) do JWT.], [_Secret_],
  [`app.auth.cookie-secure`], [Marca os _cookies_ como `Secure`; só é falso no perfil `dev` sem TLS.], [Variável],
  [`app.bootstrap.admin.email`, `app.bootstrap.admin.password`], [Administrador inicial (@sec-bootstrap).], [_Secret_],
  [`app.timezone`], [Fuso de negócio (`America/Sao_Paulo`).], [Variável],
)

// ───────────────────────── 6. Banco de dados ─────────────────────────
= Banco de dados

== Servidor e convenções
O banco é PostgreSQL 18, em contêiner próprio, com volume persistente e a versão _major_ fixada em `versions.env` (PD11). Convenções (D18, D19):

- chaves `BIGINT GENERATED ALWAYS AS IDENTITY`; o DER da especificação não muda;
- enumerações como `VARCHAR` com `CHECK`, porque acrescentar valor a `ENUM` nativo exige comandos especiais e remover valor não é suportado;
- instantes em `TIMESTAMPTZ`; datas de negócio em `DATE`;
- valores monetários em `NUMERIC(12,2)` (RNF-04);
- nomes em `snake_case`, que o Spring Boot mapeia por convenção;
- ordenação de nomes com acentuação: avaliar uma _collation_ ICU para o português do Brasil, conforme disponibilidade na imagem escolhida (PD14).

== Migrações com Flyway <sec-flyway>
As migrações ficam em `src/main/resources/db/migration` e são aplicadas na inicialização (D17). O Hibernate apenas confere o esquema (`ddl-auto=validate`).

#quadro([Regras para migrações.], (auto, 1fr),
  table.header[*Tema*][*Regra*],
  [Nome], [`V<AAAAMMDDHHmm>__descricao.sql` (data e hora em UTC), o que evita colisão de números entre ramos paralelos.],
  [Imutabilidade], [Uma migração integrada em `develop` não é editada; correções entram em nova migração. O Flyway valida somas de verificação ao iniciar.],
  [Compatibilidade], [Alterações em dois passos (expandir e depois contrair): primeiro acrescentar, depois migrar o código, por fim remover. Permite trocar a versão da aplicação sem quebrar a anterior.],
  [Conteúdo], [Somente SQL. Dados de domínio fixos não existem (enumerações são `CHECK`).],
  [Teste], [Toda alteração de esquema é aplicada em PostgreSQL real (Testcontainers) a partir de banco vazio; o CI também aplica as migrações sobre o esquema da última _tag_ (teste de atualização).],
  [Privilégios], [Em produção, recomenda-se um usuário de migração (DDL) distinto do usuário da aplicação (DML). No Compose local, um único usuário é aceitável.],
)

#codigo([Sequência inicial de migrações (nomes ilustrativos).], ```text
V202611101000__criar_usuario.sql
V202611101010__criar_cooperado_e_cliente.sql
V202611101020__criar_contrato.sql
V202611101030__criar_pagamento.sql
V202611101040__criar_despesa.sql
V202611101050__criar_refresh_token.sql
V202611101100__criar_indices.sql
```)

== Ajustes ao modelo físico <sec-fisico>
O modelo da especificação é mantido, com os acréscimos de Δ05 e Δ06. As colunas `versao` (`BIGINT NOT NULL DEFAULT 0`) entram em `usuario`, `contrato`, `pagamento` e `despesa`. A tabela `usuario` recebe `deve_trocar_senha BOOLEAN NOT NULL DEFAULT FALSE`, `falhas_login SMALLINT NOT NULL DEFAULT 0` e `bloqueado_ate TIMESTAMPTZ`. A tabela `refresh_token` é técnica e não faz parte do domínio nem do CRUD exigido pela disciplina.

#codigo([DDL de `contrato` e `pagamento` com as restrições da especificação.], ```sql
CREATE TABLE contrato (
  id                BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  cooperado_id      BIGINT        NOT NULL REFERENCES cooperado (id),
  cliente_id        BIGINT        NOT NULL REFERENCES cliente (id),
  descricao         VARCHAR(500)  NOT NULL,
  valor_total       NUMERIC(12,2) NOT NULL CHECK (valor_total > 0),
  modalidade        VARCHAR(10)   NOT NULL CHECK (modalidade IN ('UNICO','MENSAL')),
  num_parcelas      SMALLINT      NOT NULL CHECK (num_parcelas >= 1),
  dia_vencimento    SMALLINT      CHECK (dia_vencimento BETWEEN 1 AND 28),
  data_inicio       DATE          NOT NULL,
  data_fim          DATE,
  taxa_tipo         VARCHAR(10)   NOT NULL CHECK (taxa_tipo IN ('PERCENTUAL','FIXO')),
  taxa_valor        NUMERIC(12,2) NOT NULL CHECK (taxa_valor > 0),
  status            VARCHAR(20)   NOT NULL CHECK (status IN
                      ('RASCUNHO','PENDENTE_APROVACAO','ATIVO','ENCERRADO','CANCELADO')),
  motivo_reprovacao VARCHAR(300),
  criado_por_id     BIGINT        NOT NULL REFERENCES usuario (id),
  aprovado_por_id   BIGINT        REFERENCES usuario (id),
  aprovado_em       TIMESTAMPTZ,
  versao            BIGINT        NOT NULL DEFAULT 0,
  criado_em         TIMESTAMPTZ   NOT NULL DEFAULT now(),
  atualizado_em     TIMESTAMPTZ   NOT NULL DEFAULT now(),
  CONSTRAINT ck_contrato_taxa_pct CHECK (taxa_tipo <> 'PERCENTUAL' OR taxa_valor <= 100),
  CONSTRAINT ck_contrato_datas    CHECK (data_fim IS NULL OR data_fim >= data_inicio),
  CONSTRAINT ck_contrato_parcelas CHECK (
    (modalidade = 'UNICO'  AND num_parcelas = 1) OR
    (modalidade = 'MENSAL' AND num_parcelas >= 2 AND dia_vencimento IS NOT NULL))
);

CREATE TABLE pagamento (
  id               BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  contrato_id      BIGINT        NOT NULL REFERENCES contrato (id),
  numero_parcela   SMALLINT      NOT NULL CHECK (numero_parcela >= 1),
  data_vencimento  DATE          NOT NULL,
  valor_bruto      NUMERIC(12,2) NOT NULL CHECK (valor_bruto > 0),
  valor_taxa       NUMERIC(12,2) NOT NULL CHECK (valor_taxa >= 0),
  valor_liquido    NUMERIC(12,2) NOT NULL,
  status           VARCHAR(10)   NOT NULL CHECK (status IN
                     ('PREVISTO','PAGO','REPASSADO','CANCELADO')),
  data_baixa       DATE,
  baixado_por_id   BIGINT        REFERENCES usuario (id),
  data_repasse     DATE,
  repassado_por_id BIGINT        REFERENCES usuario (id),
  observacao       VARCHAR(300),
  versao           BIGINT        NOT NULL DEFAULT 0,
  criado_em        TIMESTAMPTZ   NOT NULL DEFAULT now(),
  atualizado_em    TIMESTAMPTZ   NOT NULL DEFAULT now(),
  CONSTRAINT uq_pagamento_parcela UNIQUE (contrato_id, numero_parcela),
  CONSTRAINT ck_pagamento_valores CHECK
    (valor_taxa <= valor_bruto AND valor_liquido = valor_bruto - valor_taxa),
  CONSTRAINT ck_pagamento_baixa   CHECK
    (status NOT IN ('PAGO','REPASSADO') OR data_baixa IS NOT NULL),
  CONSTRAINT ck_pagamento_repasse CHECK
    (status <> 'REPASSADO' OR data_repasse IS NOT NULL)
);
```)

#codigo([DDL da tabela técnica `refresh_token` (rotação com detecção de reuso).], ```sql
CREATE TABLE refresh_token (
  id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  usuario_id  BIGINT      NOT NULL REFERENCES usuario (id),
  token_hash  VARCHAR(64) NOT NULL UNIQUE,   -- SHA-256 em hexadecimal; o valor puro nunca é gravado
  familia     UUID        NOT NULL,          -- cadeia de rotação
  expira_em   TIMESTAMPTZ NOT NULL,
  usado_em    TIMESTAMPTZ,                   -- preenchido ao ser trocado por um novo
  revogado_em TIMESTAMPTZ,
  criado_em   TIMESTAMPTZ NOT NULL DEFAULT now()
);
```)

#quadro([Índices (o PostgreSQL não cria índices automaticamente em chaves estrangeiras).], (auto, 1fr),
  table.header[*Índice*][*Finalidade*],
  [`uq_usuario_email` em `lower(email)`], [E-mail único sem distinguir maiúsculas (RN14).],
  [`ix_contrato_cooperado (cooperado_id, status)`], [Escopo do motorista e filtros de listagem.],
  [`ix_contrato_cliente (cliente_id, status)`], [Escopo do cliente e filtros de listagem.],
  [`ix_pagamento_status_venc (status, data_vencimento)`], [Atraso, painel e relatórios de inadimplência (RF-PAG-05, RF-REL-03).],
  [`ix_despesa_coop_data (cooperado_id, data_despesa)`], [Extrato do Cooperado e escopo do motorista.],
  [`ix_despesa_origem_cat_data (origem, categoria, data_despesa)`], [Totais por categoria e período (RF-DSP-05).],
  [`ix_refresh_usuario (usuario_id)`], [Revogação de todos os _tokens_ de um usuário.],
)

== Administrador inicial <sec-bootstrap>
A senha do primeiro administrador não pode estar em uma migração, pois o repositório é versionado. Por isso um `ApplicationRunner` cria o administrador no primeiro _boot_ (D17):

- executa somente se não existir usuário `ADMINISTRADOR` e se `app.bootstrap.admin.email` e `app.bootstrap.admin.password` estiverem definidas;
- grava o usuário com `deve_trocar_senha = true`, de modo que a senha de partida é trocada no primeiro acesso;
- registra em _log_ apenas que o administrador foi criado, sem o e-mail nem a senha;
- é idempotente: nas inicializações seguintes, não faz nada.

Em desenvolvimento local, o `gcc188-infra` gera `app.bootstrap.admin.email` e `app.bootstrap.admin.password` com `scripts/init-env.sh` e mantém a mesma política: senha mínima de 12 caracteres e troca obrigatória no primeiro acesso, sem credencial fixa nem exceção de ambiente.

== Backup e retenção <sec-backup>
#quadro([Política de backup e de retenção (D37).], (auto, 1fr),
  table.header[*Item*][*Política*],
  [Backup lógico], [`pg_dump` no formato customizado, diariamente às 02:00 (`BACKUP_HOUR`, fuso `America/Sao_Paulo`), por um contêiner dedicado com `resticprofile` e `supercronic`; o dump é gravado em snapshot de um repositório restic local (`/backups/repo`) deduplicado e criptografado com `backup.passphrase`.],
  [Retenção dos backups], [7 diários, 4 semanais e 6 mensais, aplicada automaticamente pelo resticprofile (`prune`); o healthcheck verifica backup bem-sucedido nas últimas 26 h (`/backups/last-success`).],
  [Cópia externa], [Em produção (obrigatória por LGPD), ativada por `BACKUP_REMOTE`: o restic copia os snapshots já criptografados para um repositório remoto (S3, rclone ou equivalente), com retenção remota de 7 diários, 4 semanais e 6 mensais. Local: opcional.],
  [Teste de restauração], [O _script_ `restore-check` restaura o snapshot mais recente em um PostgreSQL descartável (`service=restore` em `pg_service.conf`) e executa `invariants.sql`, que falha se houver contrato `ATIVO`/`ENCERRADO` com soma dos brutos das parcelas diferente do `valor_total` (RN05). Roda no CI do repositório de infraestrutura e, na operação, semanalmente e antes de cada release.],
  [Objetivos], [RPO de 24 horas e RTO de 4 horas (RNF-22). Recuperação em ponto no tempo (arquivamento de WAL) fica como evolução para a nuvem.],
  [Logs da aplicação e do proxy], [Retenção operacional alvo de 30 dias, obtida por rotação por tamanho no driver `local` do Docker (`max-size` e `max-file` dimensionados para o volume previsto). No perfil `observability`, a retenção é definida em tempo (720 h) no Loki.],
  [Dados de auditoria], [Ficam no banco (RN11, RN15) e não são expurgados enquanto o sistema estiver em uso.],
  [Dados pessoais (LGPD)], [Os backups contêm CPF, CNPJ, e-mail e telefone: o repositório restic e a cópia externa são criptografados nativamente. Em execução, a passphrase fica em um _secret_ no _host_ (`secrets/backup.passphrase`, montado em `/run/secrets/`), com acesso restrito, e nunca é armazenada junto dos repositórios; uma cópia de recuperação é mantida fora do _host_, em local de acesso restrito. Sem a passphrase, nenhum snapshot pode ser aberto. Os _logs_ não contêm dados pessoais (@sec-obs).],
)

// ───────────────────────── 7. Autenticação ─────────────────────────
= Autenticação e autorização <sec-auth>

== Visão geral
A autenticação é própria, com Spring Security (D21), e reaproveita bibliotecas consolidadas para tudo que é criptográfico: JWT pelo Nimbus JOSE e _hash_ de senha pelo `DelegatingPasswordEncoder`. Os _tokens_ viajam em _cookies_ que o JavaScript do navegador não consegue ler, o que reduz o efeito de uma falha de XSS (OWASP, [s. d.]).

#quadro([Credenciais e _cookies_.], (auto, 1fr, 1fr),
  table.header[*Item*][*Característica*][*Atributos do _cookie_*],
  [`ACCESS_TOKEN`], [JWT assinado com HMAC-SHA256, validade de 15 minutos. _Claims_: `sub` (id do usuário), `papel`, `vinculo` (id do Cooperado ou do Cliente), `iat`, `exp` e `jti`.], [`HttpOnly; Secure; SameSite=Strict; Path=/api`],
  [`REFRESH_TOKEN`], [Valor aleatório de 256 bits; no banco fica apenas o SHA-256. Validade de 7 dias, rotativo.], [`HttpOnly; Secure; SameSite=Strict; Path=/api/v1/auth`],
  [`XSRF-TOKEN`], [Valor aleatório para proteção CSRF; o front o lê e o devolve no cabeçalho `X-XSRF-TOKEN`.], [`Secure; SameSite=Strict; Path=/` (legível pelo JavaScript)],
)

O prefixo `__Host-` não é usado porque exige `Path=/`, o que impediria restringir o caminho dos _cookies_ de _token_. Como o front e a API compartilham a origem (D28), não há CORS e `SameSite=Strict` funciona sem exceções.

#figure(
  dg(
    spacing: (2.6cm, 0.85cm),
    node((0,0), [*Navegador (SPA)*], width: 3.0cm), node((1,0), [*API*], width: 2.2cm),
    node((2,0), [*Banco*], width: 2.2cm),
    edge((0,0), (0,12), "--", ..life), edge((1,0), (1,12), "--", ..life),
    edge((2,0), (2,12), "--", ..life),
    seq-msg(0, 1, 1, [1\. `POST /auth/login` (e-mail, senha)]),
    seq-msg(1, 2, 2, [confere senha; grava `refresh_token`]),
    seq-msg(1, 0, 3, [200 + `Set-Cookie` (acesso, _refresh_, XSRF)], dashed: true),
    seq-msg(0, 1, 4, [2\. `GET /contratos` (cookie de acesso)]),
    seq-msg(1, 0, 5, [200], dashed: true),
    seq-msg(0, 1, 6, [3\. `GET /contratos` (acesso expirado)]),
    seq-msg(1, 0, 7, [401], dashed: true),
    seq-msg(0, 1, 8, [4\. `POST /auth/refresh` (cookie _refresh_)]),
    seq-msg(1, 2, 9, [marca o antigo como usado; grava o novo]),
    seq-msg(1, 0, 10, [200 + novos _cookies_], dashed: true),
    seq-msg(0, 1, 11, [5\. repete `GET /contratos` → 200]),
  ),
  caption: [Sequência de login, expiração do _token_ de acesso e renovação. A SPA renova uma única vez por falha e, se a renovação falhar, volta ao _login_ (CA-10).],
)

== Rotação do _refresh token_ e revogação
- A cada renovação, o _token_ usado recebe `usado_em` e um novo _token_ da mesma `familia` é emitido.
- Se um _token_ já usado reaparece (indício de roubo), *toda a família* é revogada e o usuário precisa entrar de novo.
- `POST /auth/logout`, troca de senha, inativação do usuário e redefinição pelo administrador revogam os _tokens_ de renovação do usuário.
- Um usuário inativado perde o acesso em até 15 minutos (validade do _token_ de acesso); a renovação é negada de imediato.

== CSRF e cabeçalhos de segurança
Além de `SameSite=Strict`, requisições `POST`, `PUT`, `PATCH` e `DELETE` exigem o cabeçalho `X-XSRF-TOKEN` igual ao _cookie_ `XSRF-TOKEN` (padrão _double submit_ do Spring Security para SPAs; OWASP, [s. d.]). A ausência responde 403 (CA-11). O proxy acrescenta HSTS, `Content-Security-Policy`, `X-Content-Type-Options`, `Referrer-Policy` e `frame-ancestors 'none'` (@sec-tls).

== Senhas e contas
#quadro([Política de senhas e de contas (PD04 e PD05).], (auto, 1fr),
  table.header[*Tema*][*Política*],
  [Armazenamento], [_Hash_ `bcrypt` com custo 12 pelo `DelegatingPasswordEncoder`, que grava o prefixo do algoritmo e permite migrar para Argon2 sem perder as senhas existentes (RNF-01).],
  [Tamanho], [Mínimo de 12 e máximo de 72 bytes (limite do `bcrypt`); sem regras de composição obrigatórias e com bloqueio de senhas comuns. A orientação do NIST (NIST, 2025) privilegia o tamanho em vez da composição (PD04).],
  [Bloqueio], [Após 5 falhas consecutivas, a conta fica bloqueada por 15 minutos (`falhas_login`, `bloqueado_ate`). A resposta ao _login_ é a mesma para e-mail inexistente, senha errada e conta bloqueada.],
  [Primeiro acesso], [Usuário criado pelo administrador, ou com senha redefinida por ele, recebe `deve_trocar_senha = true`; a API só aceita a troca de senha e o logout até que isso ocorra.],
  [Redefinição], [Pelo administrador, que informa uma senha temporária (`POST /usuarios/{id}/redefinicao-senha`). Não há envio de e-mail (D22).],
)

== Autorização
A autorização tem duas camadas, que juntas implementam a matriz da seção 11 da especificação:

+ *Papel* (RBAC): `@PreAuthorize` em cada método do controlador, com `@EnableMethodSecurity`. Papel insuficiente responde 403.
+ *Propriedade do recurso* (RN10): a consulta do serviço recebe a restrição de escopo do usuário (`EscopoDoUsuario`). Registro de outro usuário não é encontrado e responde 404.

A matriz é testada de forma exaustiva por um teste parametrizado: para cada par (operação, papel), compara-se o resultado esperado (2xx, 403 ou 404) com o da API, usando um arquivo CSV derivado da matriz como fonte do teste.

== Recuperação de senha por e-mail <sec-smtp>
O stakeholder perguntou se configurar SMTP seria muito mais complicado. O código em si é pequeno (o Spring Boot oferece `JavaMailSender`). O custo real está em três pontos: o fluxo seguro de redefinição (_token_ de uso único com expiração, resposta que não revela se o e-mail existe, invalidação de sessões); a *entregabilidade* em produção (provedor SMTP, e autenticação do domínio com SPF, DKIM e DMARC, sem os quais as mensagens caem em _spam_); e a gestão de mais um _secret_. Para desenvolvimento, um contêiner de captura de e-mails (Mailpit) elimina a dependência externa. Como o escopo da especificação exclui integrações externas, a v1 fica sem e-mail, e o design reserva a porta `NotificadorDeUsuario` no módulo `auth` para uma implementação futura (PD10).

// ───────────────────────── 8. Front-end ─────────────────────────
= Front-end (`gcc188-front`)

== Stack
O PHP foi considerado, mas descartado: o backend em Java já concentra regras e autenticação, de modo que um servidor PHP seria apenas uma camada intermediária sem função, contrariando a premissa P6 (SPA que acessa a API diretamente). A escolha (D23, D24) prioriza facilidade de desenvolvimento e de prototipagem.

#quadro([Stack do front-end.], (auto, 1fr, 1fr),
  table.header[*Componente*][*Escolha*][*Observação*],
  [Linguagem e _build_], [TypeScript em modo estrito; Vite.], [Node LTS; npm com `package-lock.json` versionado e `npm ci` no CI.],
  [Biblioteca de interface], [React 19.2 ou superior.], [Requisito do Mantine 9.],
  [Componentes], [Mantine 9 (`core`, `hooks`, `form`, `modals` e `notifications`) e `dayjs`.], [Formulários, tabelas, diálogos de confirmação (RF-WEB-10), gráficos do painel (RF-WEB-08) e datas pt-BR.],
  [Tabelas de dados], [Componente próprio `shared/ui/tabela.tsx` sobre `Table` do Mantine, ordenável e responsivo.], [PD06; `mantine-datatable` não adotado.],
  [Rotas], [React Router.], [Rotas protegidas por papel.],
  [Dados do servidor], [TanStack Query.], [_Cache_, estados de carregamento e erro (RNF-17).],
  [Formulários e validação], [`@mantine/form`, com erros do servidor aplicados aos campos (`aplicarErros`).], [React Hook Form e Zod postergados (B4); RF-WEB-04.],
  [Cliente da API e _mocks_], [`openapi-typescript` gera os tipos em `src/shared/api/schema.d.ts`; `openapi-fetch` consome a API e MSW simula respostas.], [Entrada: pacote npm `@gcc188-cooperativa/api-contract`; Orval postergado (B4).],
  [Formatação], [`Intl` e `dayjs` em `pt-BR`.], [RNF-21.],
  [Testes], [Vitest, Testing Library, MSW e `vitest-axe`.], [D26.],
  [Qualidade], [ESLint (`typescript-eslint`, `react-hooks`, `jsx-a11y`) e Prettier.], [Executados no CI e nos ganchos locais.],
)

== Organização do código
#codigo([Estrutura de diretórios do front-end.], ```text
src/
├── app/              # bootstrap, provedores, tema e layout (AppShell)
├── features/         # um diretório por módulo (auth, usuários, cooperados, clientes,
│   └── ...           # contratos, pagamentos, despesas, relatórios, painel)
├── shared/
│   ├── api/          # cliente `openapi-fetch`, `schema.d.ts` gerado e opções
│   ├── permissions/  # matriz de permissões e `acoesDisponiveis`
│   └── ui/           # CadastroLista, CadastroForm, Tabela, Campo, confirmação, Dinheiro, Data
├── mocks/            # handlers MSW, banco simulado e cenários
├── test/             # setup e utilitários de teste
├── styles.css
└── main.tsx
```)

== Dados e contrato <sec-front-dados>
O `npm run generate:api` executa `openapi-typescript` sobre o documento OpenAPI do pacote npm e gera `src/shared/api/schema.d.ts`, que é versionado. O CI regenera esse arquivo e falha se houver diferença (`git diff --exit-code`); assim, uma mudança no contrato aparece como erro de compilação, e não como falha em tempo de execução. O `openapi-fetch` tipado consome o schema em `shared/api/client.ts`, e os _handlers_ MSW em `src/mocks/` simulam respostas para desenvolvimento e testes. Orval, Zod e React Hook Form ficaram postergados (B4).

O cliente HTTP (`shared/api`) padroniza o tratamento de respostas:

- *401:* tenta uma única renovação (`POST /auth/refresh`), com uma só chamada simultânea compartilhada entre as requisições pendentes; se falhar, limpa a sessão e redireciona ao _login_ (RF-WEB-01, CA-10);
- *400 e 422:* `aplicarErros` converte `campos_invalidos` em erros do `@mantine/form`, exibidos junto ao campo (RF-WEB-04, CA-09);
- *403 e 409:* notificação com a mensagem do problema; no 409, os dados são recarregados;
- *escrita:* lê o _cookie_ `XSRF-TOKEN` e o envia em `X-XSRF-TOKEN`.

Regras de formatação: valores monetários exibidos com `Intl.NumberFormat('pt-BR', { style: 'currency', currency: 'BRL' })`, sem aritmética no cliente (D39); datas de vencimento mantidas como texto AAAA-MM-DD e formatadas por `dayjs`, nunca convertidas por `new Date('AAAA-MM-DD')`, que interpreta em UTC e pode mostrar o dia anterior.

== Sessão e permissões na interface
Como o _token_ não é legível pelo JavaScript, a SPA obtém usuário, papel e vínculo por `GET /auth/me` ao iniciar e guarda o resultado no contexto de sessão. O módulo `shared/permissions` contém uma tabela `ação → papéis` que espelha a matriz de permissões; menus, rotas e botões consultam essa tabela (RF-WEB-02, RF-WEB-11). A função pura `acoesDisponiveis(contrato, papel)` calcula as transições visíveis no detalhe do contrato (RF-WEB-05, RN12) e tem teste exaustivo (CA-08). A API continua sendo a autoridade (RNF-03).

== Telas padronizadas
Para reduzir o esforço (R7), as telas reutilizam componentes de `shared/ui`:

- `CadastroLista` e `Tabela`: filtros, ordenação, paginação e ações por linha, com estados de carregamento, vazio e erro (RF-WEB-03, RNF-17);
- `CadastroForm` e `Campo`: formulário de criação e edição com `@mantine/form` e erros do servidor junto ao campo (RF-WEB-04);
- `confirmar` e `Acoes`: diálogo de confirmação para ações irreversíveis e ações condicionadas ao papel e ao estado, como no detalhe do contrato (RF-WEB-05, RF-WEB-10).

== Prototipagem sem backend
- `npm run dev:mock` sobe o Vite com MSW; as respostas vêm dos exemplos do contrato e de cenários em `src/mocks/` (por exemplo, contrato pendente de aprovação, pagamento em atraso, erro 422). Permite construir e revisar uma tela antes de o backend existir (D25).
- `npm run dev` usa o proxy do Vite (`/api` para o backend local), reproduzindo a mesma origem da produção. No perfil `dev` sem TLS, o backend define `app.auth.cookie-secure=false`.
- O mock server do Scalar, executado a partir do repositório do contrato, serve o mesmo documento como _mock_ HTTP para ferramentas externas e testes manuais.

== Entrega
A imagem do front é construída em dois estágios: um estágio Node executa `npm ci` e `npm run build` (o `schema.d.ts` é versionado e o CI o confere contra o pacote do contrato); o estágio final usa Nginx sem privilégios apenas para servir os arquivos, com retorno a `index.html` nas rotas da SPA, cache longo para `/assets/` (nomes com _hash_), sem cache para `index.html` e uma rota `/healthz`. Como o front acessa `/api` na mesma origem, a imagem não precisa de configuração em tempo de execução. O acesso ao pacote npm privado durante o _build_ usa um _secret_ do BuildKit, que não permanece na imagem.

// ───────────────────────── 9. Infraestrutura ─────────────────────────
= Infraestrutura e implantação (`gcc188-infra`) <sec-infra>

== Estrutura do repositório
#codigo([Estrutura de diretórios do repositório de infraestrutura.], ```text
gcc188-infra/
├── compose.yaml            # serviços base: proxy, front, backend, db, backup
├── compose.dev.yaml        # sobreposição local (portas em 127.0.0.1, certificado mkcert)
├── compose.prod.yaml       # sobreposição de produção (domínio, ACME, limites, logs)
├── versions.env            # versões das imagens: backend, front, PostgreSQL, Caddy
├── .env.example            # variáveis não secretas; .env real fora do Git
├── caddy/                  # Caddyfile (produção) e Caddyfile.dev
├── backup/                 # Dockerfile, entrypoint.sh, profiles.yaml, invariants.sql, restore-check.sh
├── e2e/                    # testes Playwright do sistema integrado
├── observability/          # perfil opcional: Loki, Alloy e Grafana
├── scripts/                # init-env.sh, mkcert.sh, up.sh, reset-dev.sh
└── docs/runbook.md         # operação: subir, atualizar, restaurar, rotacionar segredos
```)

== Serviços do Compose
#quadro([Serviços, redes e verificações de saúde.], (auto, 1fr, auto, 1fr),
  table.header[*Serviço*][*Imagem*][*Rede*][*Saúde e observações*],
  [`proxy`], [`caddy:<versão>` (fixada em `versions.env`).], [`edge`], [Únicos portos publicados (80 e 443). TLS, cabeçalhos de segurança, roteamento e _logs_ de acesso em JSON.],
  [`front`], [`ghcr.io/gcc188-cooperativa/gcc188-front:${FRONT_VERSION}`], [`edge`], [`GET /healthz`. Sem privilégios, sistema de arquivos somente leitura.],
  [`backend`], [`ghcr.io/gcc188-cooperativa/gcc188-backend:${BACKEND_VERSION}`], [`edge`, `internal`], [_Readiness_ em `:8081/actuator/health/readiness` (porta de gerenciamento não publicada). _Secrets_ por arquivos. Só inicia depois de o banco ficar saudável.],
  [`db`], [`postgres:${POSTGRES_MAJOR}`], [`internal`], [`pg_isready`. Volume `pgdata`. Porta não publicada em produção; em desenvolvimento, vinculada a 127.0.0.1.],
  [`backup`], [Imagem própria com cliente do PostgreSQL, restic, resticprofile e supercronic (versões fixas no `Dockerfile`).], [`internal`], [Executa backup inicial e agenda diária via resticprofile; volume `backups`; secrets `pg_service.conf` e `backup.passphrase`; variáveis `BACKUP_HOUR` e `BACKUP_REMOTE`.],
)

A rede `internal` é declarada com `internal: true` (sem saída para fora do _host_), e somente `proxy`, `front` e `backend` participam de `edge`. Endurecimento aplicado a todos os serviços: `restart: unless-stopped`, `cap_drop: [ALL]`, `security_opt: [no-new-privileges:true]`, limites de memória e CPU e _logs_ com rotação.

== Roteamento, cabeçalhos e TLS <sec-tls>
#codigo([Trecho do `Caddyfile` de produção (D28, D29).], ```text
{$APP_DOMAIN} {
	encode zstd gzip
	header {
		Strict-Transport-Security "max-age=31536000; includeSubDomains"
		X-Content-Type-Options "nosniff"
		Referrer-Policy "strict-origin-when-cross-origin"
		Content-Security-Policy "default-src 'self'; style-src 'self' 'unsafe-inline'; img-src 'self' data:; base-uri 'self'; form-action 'self'; frame-ancestors 'none'"
		-Server
	}
	handle /api/* {
		reverse_proxy backend:8080
	}
	handle {
		reverse_proxy front:8080
	}
	log {
		output stdout
		format json
	}
}
```)

O estilo `'unsafe-inline'` é necessário apenas para estilos, porque o React aplica estilos por atributo; _scripts_ continuam restritos à própria origem. O HSTS não entra no `Caddyfile.dev`, pois o navegador o guardaria para `localhost`.

#quadro([TLS por cenário (D29).], (auto, 1fr, 1fr),
  table.header[*Trecho*][*Desenvolvimento local*][*Produção (_host_ ou nuvem)*],
  [Navegador para proxy], [Certificado emitido pelo mkcert para `localhost`, com a autoridade local instalada no sistema; montado no Caddy por `Caddyfile.dev`.], [Let's Encrypt via ACME automático do Caddy, com renovação automática. Exige domínio apontado para o _host_ e as portas 80 e 443 abertas. O volume `caddy_data` é persistente.],
  [Proxy para backend e front], [HTTP na rede privada `edge`.], [HTTP na rede privada de um único _host_. Se proxy e aplicação ficarem em _hosts_ diferentes, usar TLS interno ou mTLS.],
  [Backend para PostgreSQL], [`sslmode=disable` na rede `internal`.], [`sslmode=disable` no mesmo _host_; `verify-full` com certificado da autoridade quando o banco for gerenciado ou remoto (apenas a URL JDBC muda).],
  [Versões do protocolo], [TLS 1.2 ou superior.], [TLS 1.2 ou superior (padrão do Caddy).],
)

#figure(
  dg(
    spacing: (1.6cm, 1.0cm),
    node((0,0), [*Navegador*], name: <cli>, width: 2.2cm),
    node((1,0), [*Caddy*\ TLS 443], name: <prox>, width: 2.6cm),
    node((2,0), [*Nginx*\ (arquivos estáticos)], name: <web>, width: 2.8cm),
    node((2,1), [*Spring Boot*\ `/api/v1`], name: <api>, width: 2.8cm),
    node((3,1), [*PostgreSQL*], name: <pg>, shape: fletcher.shapes.cylinder, width: 2.2cm),
    node((3,2), [*backup*\ restic], name: <bk>, width: 2.6cm),
    node(enclose: (<prox>, <web>, <api>, <pg>, <bk>), stroke: 0.7pt + luma(90), inset: 10pt, snap: false, fill: luma(250)),
    edge(<cli>, <prox>, "<|-|>", label: [HTTPS], label-side: left),
    edge(<prox>, <web>, "-|>", label: [`/`], label-side: left),
    edge(<prox>, <api>, "-|>", label: [`/api/*`], label-side: right),
    edge(<api>, <pg>, "<|-|>", label: [JDBC], label-side: left),
    edge(<bk>, <pg>, "-|>", label: [snapshot], label-side: right),
  ),
  caption: [Diagrama de implantação: nós de execução, artefatos alocados e protocolos no host Docker (D28, D29).],
)

== Segredos e configuração <sec-segredos>
- *Desenvolvimento:* `scripts/init-env.sh` gera `.env` e os arquivos de _secrets_ com valores aleatórios (`openssl rand`), incluindo `backup.passphrase` e `pg_service.conf` (serviços libpq `backup` e `restore`); ambos estão no `.gitignore`.
- *Produção:* arquivos em `secrets/` (diretório `0700`, dono do _host_; arquivos `0444` para o contêiner conseguir lê-los), montados pelo mecanismo `secrets` do Compose em `/run/secrets/` (D31). O backend os lê por `configtree`.
- *Passphrase do backup:* em execução fica no _host_, em `secrets/backup.passphrase`, montada em `/run/secrets/backup.passphrase`; não é armazenada dentro do repositório local nem da cópia externa. Uma cópia de recuperação é mantida fora do _host_, em local de acesso restrito; sem a passphrase, nenhum snapshot pode ser aberto. O acesso no _host_ é limitado pelo diretório `secrets/` (`0700`).
- *CI:* GitHub Secrets e Variables; nenhum _secret_ de aplicação é necessário no CI, que usa apenas o `GITHUB_TOKEN`.
- *Rotação:* a troca da chave do JWT invalida as sessões ativas, o que é aceitável; o procedimento está no _runbook_.

== Caminho para a nuvem <sec-nuvem>
A v1 roda somente em Compose (D27), mas nada nela prende o sistema a um _host_ específico:

+ *Mesma pilha em uma VPS:* `docker compose -f compose.yaml -f compose.prod.yaml up -d`, com `APP_DOMAIN` e os _secrets_ do servidor.
+ *Banco gerenciado:* os serviços `db` e `backup` pertencem ao perfil `local-db` (ativado em `COMPOSE_PROFILES`); desativá-lo e informar a URL JDBC com `sslmode=verify-full` basta. O backup passa a ser do provedor.
+ *Orquestradores* (Cloud Run, ECS, Kubernetes): as imagens são OCI, a configuração é por variáveis e _secrets_, e o backend é sem estado (sessão em JWT e _refresh token_ no banco; bloqueio de login no banco), de modo que escala horizontalmente com a mesma chave de JWT.

== Observabilidade opcional
O perfil `observability` acrescenta Loki, Grafana Alloy e Grafana, com retenção de 720 horas, para consultar os _logs_ JSON por `correlation_id`. Não é necessário para a v1 e está desativado por padrão.

// ───────────────────────── 10. CI ─────────────────────────
= Integração contínua <sec-ci>

== Ganchos locais
Os ganchos são uma conveniência para falhar cedo; o CI executa as mesmas verificações e é a garantia (D33). A ferramenta é o lefthook (binário único, independente de linguagem), com `lefthook.yml` versionado em cada repositório.

#quadro([Ganchos locais por repositório.], (auto, 1fr, 1fr, 1fr),
  table.header[*Repositório*][*pre-commit*][*commit-msg*][*pre-push*],
  [`gcc188-backend`], [—.], [commitlint (_Conventional Commits_).], [`./gradlew test --tests '*Test' -x jacocoTestReport` (testes unitários).],
  [`gcc188-front`], [Prettier e ESLint com correção nos arquivos alterados.], [commitlint.], [`npm run typecheck` e `npx vitest run`.],
  [`gcc188-api-contract`], [Spectral e Prettier nos YAML alterados.], [commitlint.], [`npm run bundle` e `(cd ts && npm run build && npm run typecheck)`.],
  [`gcc188-infra`], [`yamllint`, `shellcheck`, `hadolint` e `docker compose config -q`.], [commitlint.], [—],
)

== Pipelines por repositório
Todos os _workflows_ ficam em `.github/workflows/` e usam GitHub Actions (D32). As verificações abaixo são obrigatórias para integrar PR (D34).

#quadro([Verificações dos repositórios `gcc188-backend` e `gcc188-front`.], (auto, 1fr, 1fr),
  table.header[*Verificação*][*Backend*][*Front*],
  [Estilo e tipos], [Sem Spotless/Checkstyle no build; formatação e revisão em PR.], [ESLint, Prettier (`--check`), `tsc --noEmit` e conferência do `schema.d.ts` gerado contra o pacote do contrato.],
  [Testes], [Unitários e de integração com Testcontainers; JaCoCo exige 95% de instruções e linhas (RNF-11); regras ArchUnit A1, A2, A3, A5 e A6.], [Vitest com cobertura e verificação de acessibilidade com `vitest-axe`.],
  [Contrato], [Sobe a aplicação e executa o Schemathesis contra o documento do contrato publicado (testa cada recurso com entradas geradas).], [Geração dos tipos a partir do pacote do contrato e compilação (`npm run build`).],
  [_Build_], [`./gradlew build` e `bootBuildImage` (sem publicar).], [`npm run build`; orçamento de tamanho do pacote inicial previsto para o M6.],
  [Desempenho e acessibilidade], [—], [`vitest-axe`; Lighthouse CI sobre o _build_ servido previsto para o M6 (orçamentos em @sec-rnf-revisados).],
  [Segurança], [CodeQL (Java) e varredura Trivy da imagem (não bloqueante, `continue-on-error`).], [`npm audit --omit=dev --audit-level=high` (dependências de produção); CodeQL e Trivy previstos no endurecimento.],
  [Governança], [commitlint no título do PR e nos _commits_; `source-branch-guard` para PRs em `master`.], [Idem.],
  [Migrações], [Aplicação das migrações em banco vazio e sobre o esquema da última _tag_ (`migracoes`).], [—],
)

#quadro([Verificações dos repositórios `gcc188-api-contract` e `gcc188-infra`.], (auto, 1fr),
  table.header[*Repositório*][*Verificações*],
  [`gcc188-api-contract`], [Spectral e Redocly, oasdiff contra a última _tag_, compilação do projeto Java gerado, `tsc` do pacote TypeScript, `mock-smoke` com o mock server do Scalar, Prettier, yamllint e commitlint (@sec-verif-contrato).],
  [`gcc188-infra`], [`yamllint`, `hadolint`, `shellcheck`, gate de `versions.env`, `docker compose config` nos perfis dev/ci/source/prod, Trivy na configuração, *teste ponta a ponta* (Playwright com o Compose e as versões de `versions.env`: fluxo de login, aprovação de contrato, baixa e repasse, RF-WEB, CA-08 a CA-12 e CA-15) e *teste de backup* (gera dados, executa `scripts/backup-now.sh` e valida o último snapshot com `restore-check.sh` e `invariants.sql`, CA-13). O desempenho (k6) roda no PR de release.],
)

Os testes ponta a ponta ficam no repositório de infraestrutura porque validam o conjunto, e é ali que o Compose do sistema completo existe. Eles usam as imagens `edge` mais recentes de `develop` em execuções agendadas (`e2e-edge`) e as versões fixadas em `versions.env` nos PRs. O front é construído do fonte da tag fixada no CI para validar o `Dockerfile`.

== Publicação de imagens e pacotes
- *Em _push_ para `develop`:* o backend e o front publicam imagens `edge` e `sha-<commit>` no GHCR, para alimentar os testes ponta a ponta. Não há implantação (D35).
- *Em _release_ publicada:* publicação das imagens com as etiquetas `X.Y.Z` e `X.Y`, além dos rótulos OCI (`org.opencontainers.image.source`, `version` e `revision`), que ligam a imagem ao repositório. O contrato publica os pacotes Maven e npm com a mesma versão.
- *Atualização de versões:* o Dependabot abre PRs para Gradle, npm, GitHub Actions, Docker e Docker Compose. As versões das imagens em `versions.env` avançam por PR no repositório de infraestrutura, que só passa se o teste ponta a ponta passar.
- *Cadeia de suprimentos:* Trivy na imagem do backend (não bloqueante hoje), Trivy na configuração da infraestrutura, `npm audit` nas dependências de produção do front, Dependabot e CodeQL no backend; atestado de proveniência da imagem é recomendável e opcional.

// ───────────────────────── 11. Segurança ─────────────────────────
= Segurança: visão consolidada

#quadro([Ameaças e controles (categorias do OWASP ASVS, OWASP, 2025).], (auto, 1fr, 1fr),
  table.header[*Ameaça*][*Controle*][*Onde*],
  [Credenciais fracas ou roubadas], [`bcrypt` custo 12, política de tamanho, bloqueio temporário, mensagem única de falha.], [`auth`, @sec-auth],
  [Roubo de _token_ por XSS], [_Cookies_ `HttpOnly`; CSP restritiva; _escape_ padrão do React; sem `dangerouslySetInnerHTML`.], [Proxy, front],
  [CSRF], [`SameSite=Strict` e _double submit_ com `X-XSRF-TOKEN`.], [`auth`, front],
  [Reuso de _refresh token_ roubado], [Rotação com detecção de reuso e revogação da família.], [`auth`, banco],
  [Acesso indevido a dados de outro usuário], [RBAC por método e escopo na consulta (404); teste exaustivo da matriz.], [Backend],
  [Injeção de SQL], [JPA parametrizado; `sort` com lista permitida; nenhuma concatenação de SQL.], [Backend],
  [Vazamento em respostas e _logs_], [Entidades nunca expostas; erro 500 sem detalhes; _logs_ sem dados pessoais.], [Backend],
  [Interceptação], [TLS no proxy; HSTS; `Secure` nos _cookies_.], [Proxy],
  [Dependência ou imagem vulnerável], [Dependabot, CodeQL (backend), `npm audit` (front) e Trivy (backend não bloqueante; configuração da infraestrutura bloqueante); revisão em PR.], [CI],
  [Segredo no repositório], [Segredos fora do Git; diretório `secrets/` com `0700` e arquivos `0444` para leitura pelo contêiner; varredura de segredos do GitHub ativada.], [Infra, CI],
  [Perda de dados], [Backup diário em repositório restic criptografado, cópia externa criptografada e teste de restauração.], [Infra],
)

// ───────────────────────── 12. Testes e RNF ─────────────────────────
= Testes e requisitos não funcionais revisados

== Estratégia de testes
#quadro([Níveis de teste.], (auto, 1fr, 1fr),
  table.header[*Nível*][*Escopo*][*Ferramentas e local*],
  [Unitário], [Regras puras: taxa, cronograma, estados, `acoesDisponiveis`, formatadores.], [JUnit e AssertJ (backend); Vitest (front).],
  [Fatia (_slice_)], [Controlador com segurança (`@WebMvcTest`); repositórios e `Specification` (`@DataJpaTest` com PostgreSQL real).], [Spring Test e Testcontainers.],
  [Integração], [Aplicação completa com banco real; CA-01 a CA-07, CA-11, CA-12 e CA-14; matriz de permissões.], [`@SpringBootTest`, Testcontainers, Jacoco e ArchUnit.],
  [Contrato], [A implementação respeita o documento (formatos, códigos, esquemas).], [Schemathesis no CI do backend.],
  [Componente (front)], [Telas com API simulada: CA-08 a CA-10, erros do servidor em campos, acessibilidade.], [Vitest, Testing Library, MSW e `vitest-axe`.],
  [Ponta a ponta], [Sistema integrado em Compose: fluxo principal, RF-WEB, CA-08 a CA-12 e CA-15; CA-13 no teste de backup.], [Playwright, no repositório de infraestrutura.],
  [Não funcional], [Desempenho (k6) e orçamentos do front (Lighthouse CI previsto para o M6).], [k6 em `gcc188-infra/e2e`; Lighthouse CI pendente no front.],
)

Os testes automatizados cobrem cada RN pelo menos uma vez (RNF-11). Testes que dependem de data usam um `Clock` fixo.

== Critérios de aceitação adicionais
Os cenários CA-01 a CA-15, incluindo CA-11 a CA-15, estão definidos no *Levantamento de Requisitos*, cap. 12, e são a única fonte de verdade; o design não os duplica.

== Requisitos não funcionais revisados e novos <sec-rnf-revisados>
Os valores abaixo substituem os originais onde indicado (D36). As metas de desempenho foram calibradas para o porte real do sistema, uma cooperativa com milhares de registros, e para um ambiente de referência modesto.

#quadro([RNF revisados (Δ08) e novos.], (auto, 1fr, 1fr, auto),
  table.header[*ID*][*Requisito revisado ou novo*][*Valor anterior*][*Verificação*],
  [RNF-02], [_Token_ de acesso com validade de 15 min; _refresh token_ de 7 dias, rotativo; HTTPS na implantação.], [Validade máxima de 60 min.], [Teste de integração],
  [RNF-10], [No ambiente de referência (backend com 1 CPU e 1 GiB, PostgreSQL com 1 GiB, 10 usuários virtuais) e com massa de 1.000 contratos, 12.000 pagamentos e 5.000 despesas: listagens com p95 de até 800 ms; comandos (aprovar, baixa, repasse) com p95 de até 1 s; relatórios com p95 de até 2 s.], [p95 ≤ 500 ms para até 10 mil registros em ambiente local.], [k6, antes de cada _release_],
  [RNF-11], [No backend, cobertura de pelo menos 95% de instruções e linhas (limite do JaCoCo no `check`) e toda RN com teste. No front, pelo menos 95% de linhas, statements e funções e 90% de ramos em `src/shared/**` e `src/features/auth/**`, excluindo `schema.d.ts` e testes.], [Cobertura de 70% da camada de serviço.], [JaCoCo e Vitest no CI],
  [RNF-12], [Pacotes por módulo com camadas internas; regras A1, A2, A3, A5 e A6 verificadas por ArchUnit (A4 não aplicada por associações JPA entre módulos).], [Arquitetura em camadas, por revisão.], [ArchUnit],
  [RNF-15], [O ambiente completo sobe com um comando a partir do repositório de infraestrutura, em máquina com Docker, sem instalar Java ou Node.], [Execução reproduzível via README.], [Teste ponta a ponta],
  [RNF-19], [_Cookies_ `HttpOnly`, `Secure` e `SameSite=Strict`; proteção CSRF; CSP; mesma origem, sem CORS habilitado.], [CORS restrito à origem do front.], [Teste e revisão],
  [RNF-20], [Lighthouse CI em predefinição de computador sobre o _build_ servido: LCP de até 2,5 s, pontuação de desempenho de pelo menos 80 e JavaScript inicial de até 350 kB compactado (previsão para o M6).], [Tela inicial em até 3 s em rede local.], [Lighthouse CI],
  [RNF-18], [Complemento: pontuação de acessibilidade do Lighthouse de pelo menos 90 (prevista para o M6) e nenhuma violação grave do `axe` nas telas cobertas por teste.], [Meta de WCAG 2.1 AA, sem medida.], [`vitest-axe`, Lighthouse CI],
  [RNF-22], [Disponibilidade e recuperação: RPO de 24 h e RTO de 4 h; _backup_ diário em repositório restic criptografado; restauração testada (CA-13).], [Novo.], [`restore-check`],
  [RNF-23], [Observabilidade: _logs_ JSON com `correlation_id`; _probes_ de saúde; retenção operacional de 30 dias.], [Novo.], [Inspeção],
  [RNF-24], [Cadeia de suprimentos: nenhuma vulnerabilidade crítica ou alta sem exceção documentada em imagens e dependências; versões e imagens fixadas. Exceção vigente: a varredura Trivy da imagem do backend é informativa (não bloqueante) até o M6; a configuração da infraestrutura permanece bloqueante.], [Novo.], [Trivy, Dependabot],
  [RNF-25], [Privacidade (LGPD): dados pessoais ausentes dos _logs_; _backups_ e cópias externas criptografados pelo restic. Em execução, a passphrase fica em um _secret_ no _host_ (`secrets/backup.passphrase`, montado em `/run/secrets/`), com acesso restrito, e nunca é armazenada junto dos repositórios. Uma cópia de recuperação é mantida fora do _host_.], [Novo.], [Revisão e teste],
  [RNF-26], [Reprodutibilidade: Gradle _wrapper_, `package-lock.json` e etiquetas de imagem versionados.], [Novo.], [Inspeção],
)

// ───────────────────────── 13. Plano ─────────────────────────
= Plano de implementação
O plano organiza a fase de Implementação do modelo em cascata em marcos verticais. Após cada versão do contrato, o front avança com MSW enquanto o backend implementa, o que paraleliza o trabalho (R7).

#quadro([Marcos de implementação.], (auto, auto, 1fr, 1fr),
  table.header[*Marco*][*Repositórios*][*Entregas*][*Critério de saída*],
  [M0 Fundação], [Todos], [Repositórios criados; proteções de ramo; _workflows_ de CI e de release; lefthook; Release Please; fixação das versões (Java, Spring Boot, PostgreSQL, Node); esqueleto que sobe no Compose com TLS.], [CI verde nos quatro repositórios; `compose up` com _health checks_ saudáveis.],
  [M1 Contrato 0.1], [`api-contract`], [Autenticação e usuários no OpenAPI; esquema de erros e paginação; publicação dos pacotes; mock server do Scalar.], [Pacotes Maven e npm publicados; `oasdiff` e Spectral ativos.],
  [M2 Acesso], [`backend`, `front`], [Migrações base; `auth` completo; usuários; administrador inicial; _layout_, _login_, sessão, componente de tabelas e tela de usuários.], [CA-10, CA-11, CA-12 e CA-15; login e CRUD de usuários ponta a ponta.],
  [M3 Cadastros], [Todos], [Cooperados e clientes (RF-COO, RF-CLI), com `CadastroLista` e `CadastroForm` reutilizáveis.], [CRUDs funcionando; RN14 testada.],
  [M4 Contratos e pagamentos], [Todos], [Contratos, máquina de estados, cronograma, baixa, repasse e estorno (RF-CTR, RF-PAG); detalhe do contrato com ações por papel.], [CA-01 a CA-09; matriz de permissões testada. Marco de maior risco.],
  [M5 Despesas e relatórios], [Todos], [Despesas, extrato, resumo, inadimplência e painel (RF-DSP, RF-REL, RF-WEB-08 e 09).], [Requisitos essenciais e importantes implementados.],
  [M6 Endurecimento e entrega], [Todos], [Teste ponta a ponta completo; k6; Lighthouse CI; backup e restauração (CA-13); documentação; _release_ 1.0.0 nos quatro repositórios.], [Critérios de aceitação cumpridos; RNF revisados verificados.],
)

// ───────────────────────── 14. Riscos ─────────────────────────
= Riscos de design
Os riscos R1 a R7 da especificação continuam válidos. Acrescentam-se:

#quadro([Riscos adicionais.], (auto, 1fr, 1fr),
  table.header[*Risco*][*Descrição*][*Mitigação*],
  [R8], [Deriva entre quatro repositórios (versões incompatíveis do contrato).], [Contrato como fonte; oasdiff; Schemathesis no backend; compilação do front contra tipos gerados; teste ponta a ponta no repositório de infraestrutura.],
  [R9], [Alteração incompatível no contrato propaga-se a dois consumidores.], [Política de versionamento (@sec-evolucao); `deprecated` antes de remover; PRs coordenados.],
  [R10], [Automação de _release_ combinada com Git Flow é incomum e pode travar o fluxo (PR de retorno, PR de release).], [Fluxo descrito e automatizado (@sec-ramos); experimentar no M0 com repositórios vazios antes de haver código.],
  [R11], [Leitura de pacotes do GitHub Packages exige _token_ também para pacotes públicos.], [`GITHUB_TOKEN` no CI; _token_ pessoal com leitura de pacotes documentado no README; alternativa: publicar em registros públicos (PD02).],
  [R12], [Complexidade de _cookies_, CSRF e renovação de _tokens_ na SPA.], [Cliente HTTP único; testes CA-10, CA-11 e CA-12; Spring Security com configuração padrão para SPAs.],
  [R13], [Compatibilidade das bibliotecas com versões _major_ recentes (Spring Boot 4, Jackson 3, Mantine 9, Vite).], [Fixar versões no M0; Dependabot agrupado; verificar o gerador do contrato com `useSpringBoot4` e `useJackson3`.],
  [R14], [Testcontainers e _builds_ de imagem alongam o CI.], [Cache de dependências; testes pesados só em PR; paralelismo de _jobs_.],
  [R15], [Backup existente mas nunca restaurado.], [`restore-check` no CI e na rotina; CA-13.],
  [R16], [Certificado ACME não emitido (domínio, portas ou limites).], [Volume persistente para `caddy_data`; teste prévio com o ambiente de homologação do Let's Encrypt; _runbook_.],
)

// ───────────────────────── 15. Pendências ─────────────────────────
= Pendências, premissas e definições de design <sec-pendencias>
As definições já confirmadas foram incorporadas à especificação e aos repositórios (Δ01 a Δ12). A tabela mantém o registro das decisões confirmadas e das definições ainda em aberto (PD14).

#quadro([Pendências, premissas e definições de design.], (auto, 1fr, 1fr),
  table.header[*ID*][*Item*][*Valor ou situação adotada*],
  [`PD01`], [Nome da organização no GitHub (escopo dos pacotes e das imagens).], [Definido: `gcc188-cooperativa`.],
  [`PD02`], [Aceitar _token_ pessoal para ler pacotes no GitHub Packages ou publicar em registros públicos (Maven Central e npmjs).], [GitHub Packages.],
  [`PD03`], [Pacote base Java e `groupId`.], [`br.ufla.cooperativa` e `br.ufla.gcc188`.],
  [`PD04`], [Política de senha: tamanho mínimo (12 ou 15) e bloqueio (5 falhas, 15 min).], [12 caracteres; bloqueio como descrito.],
  [`PD05`], [Troca obrigatória de senha no primeiro acesso e após redefinição pelo administrador.], [Adotada (CA-15).],
  [`PD06`], [Biblioteca de tabelas compatível com Mantine 9.], [Definida: componente próprio `shared/ui/tabela.tsx`; `mantine-datatable` não adotado.],
  [`PD07`], [_Hotfix_ entra por `develop` e é promovido, em vez de ir direto a `master`, para respeitar "somente `develop` para `master`".], [Por `develop`.],
  [`PD08`], [Um revisor obrigatório por PR, com equipe de duas pessoas.], [Um revisor que não seja o autor; enquanto houver um único autor humano com escrita, 0 revisores aprovadores (exceção registrada no CONTRIBUTING da organização).],
  [`PD09`], [Local dos testes ponta a ponta.], [`gcc188-infra/e2e`.],
  [`PD10`], [Recuperação de senha por e-mail (SMTP, Mailpit em desenvolvimento) após a 1.0.], [Fora da v1.],
  [`PD11`], [Versão _major_ do PostgreSQL.], [Definida: PostgreSQL 18 (`POSTGRES_MAJOR=18` em `versions.env`; imagem `postgres:18-alpine` nos testes e no CI).],
  [`PD12`], [Versão do Spring Boot (4.1 ou 4.2 prevista para novembro de 2026).], [Definida: Spring Boot 4.2.X.],
  [`PD13`], [Hospedagem e domínio da demonstração, se houver.], [Somente local.],
  [`PD14`], [_Collation_ ICU para ordenação em português.], [Padrão da imagem, a verificar.],
  [`PD15`], [D38 a D42 (nomes JSON em `snake_case`, dinheiro como número, `HALF_UP`, eventos de domínio, Caddy).], [Aprovadas e incorporadas ao Design e à especificação.],
)

*Gestão de mudanças.* Vale o fluxo da especificação: solicitação registrada, análise de impacto (agora incluindo contrato, backend, front e infraestrutura), aprovação e atualização por PR em ramo `docs/*`.

// ───────────────────────── 16. Regras de codificação ─────────────────────────
= Regras de codificação <sec-rc>

#quadro([Regras de codificação adotadas.], (auto, 1fr, 1fr),
  table.header[*ID*][*Regra*][*Verificação*],
  [`RC01`], [Notação: TS/React usa PascalCase para componentes e tipos, camelCase para funções e variáveis e kebab-case para arquivos; Java usa PascalCase para classes e camelCase para métodos; SQL usa `snake_case`.], [Revisão de PR + ESLint.],
  [`RC02`], [Documentação e comentários: toda função exportada em TS tem JSDoc com `@param` e `@returns`; todo método público Java tem Javadoc; comentários só explicam regra de negócio não óbvia.], [Revisão de PR.],
  [`RC03`], [Formatação: um formatador por repositório, executado antes do _commit_; 2 espaços em TS, 4 em Java; fins de linha LF.], [Hook local + CI.],
  [`RC04`], [SOLID: uma responsabilidade por classe ou módulo; dependências por abstração (portas em `service`); regras A1, A2, A3, A5 e A6 verificadas por ArchUnit (A4 não aplicada por associações JPA entre módulos).], [ArquiteturaTest.],
  [`RC05`], [Clean Code: funções curtas, nomes que descrevem a ação, sem `any` em TS, sem parâmetros booleanos, limites de complexidade, de parâmetros e de linhas.], [ESLint.],
  [`RC06`], [Regras de domínio: RN01 a RN14 ficam em `service` ou no domínio, nunca no controlador; operações com 3 ou mais tabelas são atômicas; o estado do contrato só muda pela máquina de estados RN12.], [Testes de integração.],
)

A verificação destas regras é registrada em PR; onde o ferramental ainda não existe (por exemplo Lighthouse CI), a regra figura como prevista, não como item concluído.

// ───────────────────────── Referências ─────────────────────────
#heading(numbering: none)[Referências]
#set par(first-line-indent: 0pt, justify: false, leading: 0.65em)

BROWN, Simon. *The C4 model for visualising software architecture*. [S. l.]: [s. n.], [s. d.]. Disponível em: https://c4model.com/. Acesso em: 5 nov. 2026.

CONVENTIONAL COMMITS. *Conventional Commits 1.0.0*. [S. l.]: [s. n.], [s. d.]. Disponível em: https://www.conventionalcommits.org/. Acesso em: 5 nov. 2026.

FORSGREN, Nicole; HUMBLE, Jez; KIM, Gene. *Accelerate*: the science of lean software and DevOps. Portland: IT Revolution Press, 2018.

FOWLER, Martin. *Patterns of enterprise application architecture*. Boston: Addison-Wesley, 2002.

GOOGLEAPIS. *Release Please*. [S. l.]: GitHub, [s. d.]. Disponível em: https://github.com/googleapis/release-please. Acesso em: 5 nov. 2026.

ISO/IEC/IEEE. *ISO/IEC/IEEE 42010:2022*: software, systems and enterprise – architecture description. Geneva: ISO, 2022.

NIST. *Digital identity guidelines*: authentication and authenticator management (SP 800-63B-4). Gaithersburg: National Institute of Standards and Technology, 2025. Disponível em: https://pages.nist.gov/800-63-4/. Acesso em: 5 nov. 2026.

NOTTINGHAM, Mark; WILDE, Erik; DALAL, Sanjay. *RFC 9457*: problem details for HTTP APIs. [S. l.]: Internet Engineering Task Force, 2023. Disponível em: https://www.rfc-editor.org/info/rfc9457/. Acesso em: 5 nov. 2026.

NYGARD, Michael. *Documenting architecture decisions*. [S. l.]: Cognitect, 2011. Disponível em: https://www.cognitect.com/blog/2011/11/15/documenting-architecture-decisions. Acesso em: 5 nov. 2026.

OPENAPI INITIATIVE. *OpenAPI Specification v3.1.1*. [S. l.]: Linux Foundation, 2024. Disponível em: https://spec.openapis.org/oas/v3.1.1.html. Acesso em: 5 nov. 2026.

OWASP. *Cheat Sheet Series*: Cross-Site Request Forgery Prevention; JSON Web Token for Java; Password Storage. [S. l.]: OWASP Foundation, [s. d.]. Disponível em: https://cheatsheetseries.owasp.org/. Acesso em: 5 nov. 2026.

OWASP. *Application Security Verification Standard (ASVS)*. Versão 5.0. [S. l.]: OWASP Foundation, 2025. Disponível em: https://asvs.owasp.org/. Acesso em: 5 nov. 2026.

PRESTON-WERNER, Tom. *Semantic Versioning 2.0.0*. [S. l.]: [s. n.], 2013. Disponível em: https://semver.org/. Acesso em: 5 nov. 2026.

SPRING. *Spring Boot reference documentation*. [S. l.]: Broadcom, [s. d.]. Disponível em: https://docs.spring.io/spring-boot/. Acesso em: 5 nov. 2026.

WIGGINS, Adam. *The twelve-factor app*. [S. l.]: [s. n.], 2017. Disponível em: https://12factor.net/. Acesso em: 5 nov. 2026.
