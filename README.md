# Cooperativa de Transportes — Sistema de Gestão

Sistema web de apoio à gestão financeira de uma **cooperativa de transportes**: API REST, interface web (SPA) e ambiente executável em contêineres. Projeto da disciplina GCC188 (UFLA, 2026-2).

> **Este é o repositório âncora do projeto.** O código vive em quatro repositórios desta organização (ver [Estrutura de pastas](#5-estrutura-de-pastas)); aqui ficam o documento de requisitos, o design e o protótipo de interfaces.

## 1. Contexto do problema e da solução

A cooperativa reúne motoristas autônomos (**cooperandos**) que prestam serviços de transporte a **clientes**. O contrato é firmado **entre o cliente e o cooperando**; a cooperativa não é parte dele, mas **intermedeia o fluxo financeiro**: recebe o pagamento do cliente, retém a **taxa** (percentual ou fixa, definida por contrato) e repassa o **valor líquido** ao cooperando. Contratos, aprovações, cronogramas de pagamento, baixas, repasses, despesas e relatórios eram controlados manualmente.

O sistema atende quatro perfis (administrador, financeiro, motorista/cooperando e cliente) e oferece:

- **Autenticação** por e-mail e senha, sessão por _cookie_ e autorização por papel (RF-AUT-01 a 03);
- **CRUD de usuários** — operação sobre uma tabela (RF-USR-01 a 04);
- **Cadastro de cooperandos e clientes**, cada um com seu usuário de acesso vinculado em transação única (RF-COO-01 a 04; RF-CLI-01 a 04);
- **Contratos** com ciclo de aprovação (RASCUNHO → PENDENTE_APROVACAO → ATIVO → ENCERRADO/CANCELADO) e geração automática do cronograma — operação sobre quatro tabelas relacionadas (RF-CTR-01 a 10);
- **Pagamentos** com baixa, repasse e estorno (RF-PAG-01 a 05);
- **Despesas** da cooperativa e dos cooperandos, com totalização (RF-DSP-01 a 05);
- **Relatórios**: extrato do cooperando, resumo financeiro, inadimplência e painéis por perfil (RF-REL-01 a 04);
- **Interface web** por perfil (RF-WEB-01 a 11) — protótipo navegável em https://gcc188-cooperativa.github.io/gcc188-docs/.

A lista completa (≈50 RF, 21 RNF e 15 regras de negócio) está no [documento de requisitos](Requisitos/Levantamento%20de%20Requisitos.pdf).

## 2. Instruções para uso

### Sistema completo (recomendado)

Requisitos: Docker com Compose ≥ 2.24 ou Podman com o provider Compose em `~/.docker/cli-plugins/docker-compose`, e `openssl`; opcional: [mkcert](https://github.com/FiloSottile/mkcert).

```bash
git clone https://github.com/gcc188-cooperativa/gcc188-infra.git
cd gcc188-infra
scripts/up.sh dev        # gera .env, secrets/ e certificado local e sobe tudo
# Acesse https://localhost:8443  →  admin@teste.com / admin (credencial local de desenvolvimento)
```

Para encerrar: `scripts/down.sh dev` (preserva os dados) ou `scripts/reset-dev.sh` (destrutivo). Detalhes no [runbook](https://github.com/gcc188-cooperativa/gcc188-infra/blob/master/docs/runbook.md). O caminho padrão usa as imagens públicas do GHCR e não exige token; para construir backend e front dos fontes, use `scripts/up.sh dev --source` com um token pessoal com permissão `read:packages` (veja o [README do gcc188-infra](https://github.com/gcc188-cooperativa/gcc188-infra#readme)).

### Apenas a API, em desenvolvimento

```bash
git clone https://github.com/gcc188-cooperativa/gcc188-backend.git && cd gcc188-backend
docker run -d --name pg -e POSTGRES_DB=cooperativa -e POSTGRES_USER=cooperativa \
  -e POSTGRES_PASSWORD=cooperativa -p 5432:5432 postgres:18
SPRING_PROFILES_ACTIVE=dev ./gradlew bootRun
```

### Mock da API (sem backend e sem banco)

```bash
git clone https://github.com/gcc188-cooperativa/gcc188-api-contract.git && cd gcc188-api-contract
npm ci && npm run mock     # Prism em http://127.0.0.1:4010
```

## 3. Instruções para devs

| Repositório | Preparo | Verificações | Execução |
|---|---|---|---|
| `gcc188-api-contract` | `npm ci` (instala os ganchos lefthook) | `npm run lint` (Spectral + Redocly + Prettier), `npm run mock:smoke` | `npm run mock` (Prism) |
| `gcc188-backend` | `npm ci` | `./gradlew test` (Testcontainers: exige Docker) | `SPRING_PROFILES_ACTIVE=dev ./gradlew bootRun` |
| `gcc188-front` | `npm ci` (instala os ganchos lefthook) | `npm run lint`, `npm run format:check`, `npm run typecheck`, `npm test` (Vitest + MSW) | `npm run dev` (proxy de `/api`) ou `npm run dev:mock` (MSW) |
| `gcc188-infra` | `npm ci` | `yamllint`, `shellcheck`, `hadolint` (nos ganchos) | `scripts/up.sh dev` |
| `gcc188-docs` | Typst 0.15 para recompilar os PDFs | `typst compile --package-path typst/packages` dos dois documentos; `lychee` nos links (jobs `typst` e `links` do CI) | — |

**Padrões de contribuição:** ver [Regras de uso do Git](#9-regras-de-uso-do-git-tarefa-21). Política de ramos e proteções: [Design, cap. 3](Design/Design.pdf).

## 4. Tecnologias

- **backend:** Java 25 (LTS); Spring Boot 4.0 (Spring Framework 7, Jakarta EE 11, Jackson 3); Gradle 9.1 (Kotlin DSL); Spring Data JPA / Hibernate ORM; Flyway (migrações versionadas); Spring Security 7 + Nimbus JOSE (JWT); Jakarta Bean Validation; Testcontainers 2 (testes de integração com PostgreSQL).
- **banco de dados:** PostgreSQL 18 (relacional).
- **frontend:** TypeScript (modo estrito); React 19.2; Mantine 9 (incluindo Mantine Form); Vite; React Router; TanStack Query; `openapi-fetch` com tipos gerados por `openapi-typescript` a partir de `index.d.ts` do contrato; MSW; Vitest + Testing Library. Orval, Zod e React Hook Form constam como dívida técnica postergada — a stack em uso é Mantine Form + `openapi-typescript`.
- **outras:** Docker Engine ou Podman + Compose 2.24 (execução reproduzível do sistema completo); Caddy 2.10 (proxy reverso com TLS); Redocly CLI 1.25 (bundle do contrato); Spectral 6.13 (lint do contrato); Prism 5.12 (mock do contrato); Playwright (testes ponta a ponta); k6 (teste de desempenho); Loki + Alloy + Grafana (observabilidade opcional); release-please nos repositórios de código (versionamento semântico e changelog; neste repositório as releases são manuais); Typst (documentação em padrão ABNT).

## 5. Estrutura de pastas

O projeto é uma organização com cinco repositórios (decisão D03/Δ01 do Design):

```text
github.com/gcc188-cooperativa/
├── gcc188-docs/           # ← ESTE REPOSITÓRIO (âncora)
│   ├── README.md
│   ├── Requisitos/         # documento de requisitos (Typst + PDF) e protótipo de telas
│   ├── Design/             # documento de design (Typst + PDF)
│   ├── Padrões Adotados/   # índice dos padrões seguidos no projeto
│   └── typst/packages/     # extensão local `abntyp-ufla` versionada para o CI
├── gcc188-api-contract/    # contrato OpenAPI 3.1 da API (fonte de verdade; gera pacotes Java/npm)
├── gcc188-backend/         # API REST (Java 25 + Spring Boot 4), migrações e testes
├── gcc188-front/           # interface web (React 19 + Mantine) consumindo a API
└── gcc188-infra/           # Docker Compose, Caddy, backup, e2e, observabilidade
```

Os documentos importam `@local/abntyp-ufla:0.1.0`. A extensão está versionada em
`typst/packages/local/abntyp-ufla/0.1.0` (MIT; a marca da UFLA tem aviso próprio em
`NOTICE.md`), então compile com `--package-path typst/packages` — não é preciso instalar o
pacote localmente.

## 6. Equipe

- [Arthur Valadares Campideli](https://github.com/ArthurValadaresUFLA)
- Júlia Ribeiro Souza

## 7. Desvios de ferramenta (declarados)

| Exigência da planilha | Ferramenta usada | Justificativa |
|---|---|---|
| Diagramas no Astah UML (#11) | Typst + fletcher (mesmos diagramas UML) | diagramas versionáveis em texto, integrados ao documento ABNT; fontes em `Requisitos/` |
| Protótipo no Figma (#10) | HTML próprio por perfil + https://gcc188-cooperativa.github.io/gcc188-docs/ | protótipo navegável real, com as mesmas telas do mapa de navegação do documento |
| Um repositório (#1) | Organização com 5 repositórios (Design, Δ01/D03) | ciclos de vida distintos por componente; este repo âncora concentra o que a disciplina verifica |

## 8. Requisitos não funcionais

Os 21 RNF estão no capítulo 7 do documento de requisitos — mensuráveis e com forma de verificação (ex.: RNF-10 listagens p95 ≤ 500 ms com até 10 mil registros; RNF-11 cobertura ≥ 70% da camada de serviço; RNF-16 interface nas duas versões mais recentes de Chrome, Firefox, Edge e Safari).

## 9. Regras de uso do Git (tarefa #21)

- **Ramos:** _trunk-based_ protegido em `master`; trabalho em ramos curtos `feat/*`, `fix/*`, `docs/*`, `chore/*`, `ci/*`, `test/*` e `hotfix/*` (até dois dias úteis), integrados por PR revisado e _squash merge_. O prefixo `feature/*` não é usado.
- **Tags:** baselines da documentação seguem `vX.Y.Z`. As tags históricas `V0.1` e `V0.2` são preservadas; a série atual é `v0.3.0`, `v0.4.0`, `v0.5.0` e `v0.6.0`, e a próxima baseline é `v0.7.0`. As releases deste repositório são manuais e documentadas (não usam Release Please).
- **Commits:** _Conventional Commits_ `tipo(escopo): descrição` com escopo da pasta — `requisitos`, `prototipo`, `design`, `padroes`, `ci`, `deps`, `docs` (ver `commitlint.config.cjs`). Ex.: `docs(design): adicionar diagrama de pacotes (#19)` e, quando ligado a um requisito, `docs(requisitos): atualizar levantamento (RF-USR-01)`. Referência sugerida na tarefa: [iuricode/padrões-de-commits](https://github.com/iuricode/padroes-de-commits); adotamos Conventional Commits em vez disso por compatibilidade com commitlint, Release Please e geração automática de changelog.
- **Pastas:** documentação em `Requisitos/` e `Design/`; padrões em `Padrões Adotados/`; protótipo em `Requisitos/prototipo/`. Código-fonte e artefatos ficam nos repositórios de cada componente; `node_modules/` e saídas geradas não são versionados.
- **`.gitignore`:** ignora artefatos locais e arquivos sensíveis, mantendo o repositório focado em documentação versionável.
  - `node_modules/`: dependências do tooling Node (commitlint/lefthook).
  - `.env`, `.env.*` (exceto `.env.example`): configuração local e segredos.
  - `.idea/`, `.vscode/`, `*.iml`, `*.log`, `.DS_Store`, `Thumbs.db`: metadados de IDE, logs e arquivos de SO.
- **Verificação:** `lefthook` valida `commit-msg` com _commitlint_; o CI valida título de PR e commits. Não há gancho local de `pre-push` neste repositório (a verificação de push/PR é feita pelo GitHub Actions); o histórico de hooks fica em `lefthook.yml`.
