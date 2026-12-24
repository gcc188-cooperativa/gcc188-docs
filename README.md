# Cooperativa de Transportes — Sistema de Gestão

Sistema web de apoio à gestão financeira de uma **cooperativa de transportes**: API REST, interface web (SPA) e ambiente executável em contêineres. Projeto da disciplina GCC188 (UFLA, 2026-2).

**Este é o repositório âncora do projeto.** Aqui ficam o documento de requisitos, o design, os padrões adotados e o protótipo de telas; o código-fonte vive nos repositórios de cada componente.

## Documentos e links

| Documento | Local / link |
| --- | --- |
| Levantamento de Requisitos | [`Requisitos/Levantamento de Requisitos.pdf`](Requisitos/Levantamento%20de%20Requisitos.pdf) · fonte [`Requisitos/Levantamento de Requisitos.typ`](Requisitos/Levantamento%20de%20Requisitos.typ) |
| Design de Software | [`Design/Design.pdf`](Design/Design.pdf) · fonte [`Design/Design.typ`](Design/Design.typ) |
| Padrões adotados | [`Padrões Adotados/README.md`](Padrões%20Adotados/README.md) |
| Protótipo navegável | <https://gcc188-cooperativa.github.io/gcc188-docs/> (fonte em `Requisitos/prototipo/index.html`) |
| Marca e ícones | `Logo/` |

## Início rápido

### Sistema completo (recomendado)

Requisitos: Docker com Compose ≥ 2.24 ou Podman com o provider Compose em `~/.docker/cli-plugins/docker-compose`, e `openssl`; opcional: [mkcert](https://github.com/FiloSottile/mkcert) para evitar o aviso de certificado local.

```bash
git clone https://github.com/gcc188-cooperativa/gcc188-infra.git
cd gcc188-infra
scripts/up.sh dev
# Acesse https://localhost:8443 — administrador inicial em secrets/app.bootstrap.admin.email
# senha inicial em secrets/app.bootstrap.admin.password (troca obrigatória no primeiro acesso)
```

Para encerrar: `scripts/down.sh dev` (preserva os dados) ou `scripts/reset-dev.sh` (destrutivo). O caminho padrão usa as imagens públicas do GHCR fixadas em `versions.env` e não exige token. Para construir backend e front dos fontes, use `scripts/up.sh dev --source` com um token pessoal com `read:packages`. Operação e produção: [runbook do gcc188-infra](https://github.com/gcc188-cooperativa/gcc188-infra/blob/master/docs/runbook.md).

### Apenas a API, em desenvolvimento

```bash
git clone https://github.com/gcc188-cooperativa/gcc188-backend.git && cd gcc188-backend
export GITHUB_ACTOR="<seu-usuario>" GITHUB_TOKEN="<token com read:packages>"
docker run -d --name pg -e POSTGRES_DB=cooperativa -e POSTGRES_USER=cooperativa \
  -e POSTGRES_PASSWORD=cooperativa -p 5432:5432 postgres:18
export DB_URL="jdbc:postgresql://localhost:5432/cooperativa"
export DB_USER="cooperativa"
export DB_PASSWORD="cooperativa"
export APP_AUTH_JWT_SECRET="$(openssl rand -base64 48)"
export APP_BOOTSTRAP_ADMIN_EMAIL="<e-mail do administrador>"
export APP_BOOTSTRAP_ADMIN_PASSWORD="<senha com 12 ou mais caracteres>"
SPRING_PROFILES_ACTIVE=dev ./gradlew bootRun
```

O perfil `dev` exige `DB_URL`, `DB_USER`, `DB_PASSWORD` e `APP_AUTH_JWT_SECRET` (≥ 32 bytes) por ambiente e não cria administrador com credencial fixa; defina `APP_BOOTSTRAP_ADMIN_EMAIL` e `APP_BOOTSTRAP_ADMIN_PASSWORD` (mínimo de 12 caracteres) para o administrador inicial ou use `scripts/up.sh dev` do `gcc188-infra`, que gera as credenciais em `secrets/`.

### Mock da API (sem backend e sem banco)

```bash
git clone https://github.com/gcc188-cooperativa/gcc188-api-contract.git && cd gcc188-api-contract
npm ci && npm run mock   # mock server do Scalar em http://127.0.0.1:4010
```

## Repositórios da organização

O projeto é uma organização com quatro repositórios de produto e este repositório âncora de documentação — cinco no total (decisão D03/Δ01 do Design):

| Repositório | Conteúdo |
| --- | --- |
| `gcc188-docs` | **Âncora** — requisitos, design, padrões e protótipo de telas |
| `gcc188-api-contract` | Contrato OpenAPI 3.1 (fonte de verdade) e geração dos pacotes Java/npm |
| `gcc188-backend` | API REST em Java 25 + Spring Boot 4, migrações Flyway e testes |
| `gcc188-front` | SPA em React 19 + TypeScript + Mantine 9 consumindo o contrato |
| `gcc188-infra` | Docker Compose, Caddy, backup, e2e, k6 e observabilidade opcional |

## Escopo do sistema

A cooperativa intermedeia o fluxo financeiro entre Clientes e Cooperados: recebe o pagamento, retém a taxa definida no contrato e repassa o valor líquido ao Cooperado. O sistema atende Administrador, Financeiro, Motorista/Cooperado e Cliente, cobrindo:

- **Autenticação e sessão** por e-mail/senha, _cookies_ `HttpOnly`, _refresh token_ rotativo, CSRF e autorização por papel (RF-AUT-01 a 09);
- **Usuários, Cooperados e Clientes**, com usuário de acesso vinculado em transação única e troca obrigatória de senha no primeiro acesso (RF-USR, RF-COO, RF-CLI, RF-AUT-07, RF-AUT-09);
- **Contratos** com ciclo RASCUNHO → PENDENTE_APROVACAO → ATIVO → ENCERRADO/CANCELADO e cronograma automático de pagamentos (RF-CTR-01 a 10);
- **Pagamentos e repasses** com baixa, repasse e estorno (RF-PAG-01 a 05);
- **Despesas** da cooperativa e dos Cooperados, com totalização (RF-DSP-01 a 05);
- **Relatórios e painéis** por perfil: extrato, resumo financeiro, inadimplência e indicadores (RF-REL-01 a 04);
- **Interface web** por perfil (RF-WEB-01 a 11).

## Para desenvolvedores

| Repositório | Preparo | Verificações | Execução |
| --- | --- | --- | --- |
| `gcc188-api-contract` | `npm ci` | `npm run lint`, `npm run mock:smoke`; geradores em `java/` e `ts/` | `npm run mock` (mock server do Scalar) |
| `gcc188-backend` | `npm ci` (ganchos) e token `read:packages` | `./gradlew test` e `./gradlew build` (Testcontainers exige Docker/Podman) | `SPRING_PROFILES_ACTIVE=dev ./gradlew bootRun` (com as variáveis de ambiente da seção acima) |
| `gcc188-front` | `export NODE_AUTH_TOKEN=$(gh auth token)` e `npm ci` | `npm run lint`, `npm run format:check`, `npm run typecheck`, `npm test`, `npm run build` | `npm run dev` (proxy de `/api`) ou `npm run dev:mock` (MSW) |
| `gcc188-infra` | `npm ci` (ganchos) | ganchos `yamllint`, `shellcheck`, `hadolint` e `docker compose config` | `scripts/up.sh dev` |
| `gcc188-docs` | `npm ci` (ganchos) e Typst 0.15.1 | compilação dos PDFs e `lychee` nos links (jobs `typst` e `links`) | — |

Cada README de repositório detalha o ciclo de vida local. Padrões de contribuição da organização: [`CONTRIBUTING.md`](https://github.com/gcc188-cooperativa/.github/blob/master/CONTRIBUTING.md).

## Tecnologias

- **Backend:** Java 25 (LTS), Spring Boot 4.2.X (Spring Framework 7, Jakarta EE 11, Jackson 3), Gradle 9.9.X (Kotlin DSL), Spring Data JPA/Hibernate, Flyway, PostgreSQL 18, Spring Security + Nimbus JOSE (JWT em cookies), Jakarta Bean Validation e Testcontainers 2.
- **Frontend:** TypeScript estrito, React 19.2, Mantine 9 (incluindo Mantine Form), Vite 7, React Router 7, TanStack Query, `openapi-fetch` com tipos gerados por `openapi-typescript`, MSW, Vitest + Testing Library. Orval, Zod e React Hook Form constam como dívida técnica postergada (B4).
- **Infraestrutura e ferramentas:** Docker Engine ou Podman + Compose 2.24, Caddy 2.10 (proxy reverso e TLS), Playwright, k6, Loki + Alloy + Grafana (opcional), Redocly CLI, Spectral, mock server do Scalar, Release Please (exceto neste repositório) e Typst para os documentos em padrão ABNT.

## Documentação em Typst

Os documentos importam a extensão local `@local/abntyp-ufla:0.1.0`, versionada em `typst/packages/local/abntyp-ufla/0.1.0` (licença MIT; a marca da UFLA tem aviso próprio em `NOTICE.md`). Compile informando o caminho dos pacotes:

```bash
typst compile --package-path typst/packages "Requisitos/Levantamento de Requisitos.typ"
typst compile --package-path typst/packages "Design/Design.typ"
```

O CI (`.github/workflows/ci.yml`) compila os dois documentos com Typst 0.15.1 e verifica os links com `lychee` (jobs `typst` e `links`). O workflow `pages.yml` publica `Requisitos/prototipo/` no GitHub Pages a cada push em `master`; o `governance.yml` valida título de PR e commits.

## Requisitos não funcionais e desvios declarados

Os 26 requisitos não funcionais (RNF-01 a RNF-26) do capítulo 13 do Design e do capítulo 7 do documento de requisitos — incluindo os revisados e os novos, como PostgreSQL 18, cobertura, acessibilidade, cadeia de suprimentos, privacidade e reprodutibilidade — são mensuráveis e indicam a forma de verificação (desempenho, cobertura, portabilidade, acessibilidade, navegadores compatíveis e segurança).

| Exigência da lista de tarefas | Ferramenta usada | Justificativa |
| --- | --- | --- |
| Diagramas UML no Astah (item #11) | Typst + fletcher | diagramas UML versionáveis em texto e integrados ao documento ABNT; fontes em `Requisitos/` |
| Protótipo no Figma (item #10) | HTML próprio por perfil + GitHub Pages | protótipo navegável real, com as mesmas telas do mapa de navegação |
| Um repositório (item #1) | Organização com quatro repositórios de produto e este repositório âncora (cinco no total; D03/Δ01) | ciclos de vida distintos por componente; este repositório âncora concentra o que a disciplina verifica |

## Equipe

- [Arthur Valadares Campideli](https://github.com/ArthurValadaresUFLA)
- Júlia Ribeiro Souza

## Fluxo de trabalho

Regras de uso do Git (item #21 da lista de tarefas da disciplina):

- **Ramos:** _trunk-based_ protegido em `master`; trabalho em ramos curtos `docs/*`, `feat/*`, `fix/*`, `chore/*`, `ci/*`, `test/*` e `hotfix/*` (até dois dias úteis), integrados por PR revisado e _squash merge_. O prefixo `feature/*` não é usado.
- **Commits:** Conventional Commits `tipo(escopo): descrição`, com escopo de pasta válido em `commitlint.config.cjs` (`requisitos`, `prototipo`, `design`, `padroes`, `ci`, `deps`, `docs`). Exemplos: `docs(design): adicionar diagrama de pacotes (#19)` e `docs(requisitos): atualizar levantamento (RF-USR-01)`. O `lefthook` valida `commit-msg` com commitlint.
- **Tags e releases:** baselines da documentação seguem `vX.Y.Z` e são manuais e documentadas (não usam Release Please). As tags históricas `V0.1` e `V0.2` são preservadas; a série atual vai até `v0.6.0` e a próxima baseline é `v0.7.0`.
- **Pastas e artefatos:** documentação em `Requisitos/`, `Design/` e `Padrões Adotados/`; protótipo em `Requisitos/prototipo/`; extensão Typst em `typst/packages/`. `node_modules/`, `.env`, IDE, logs e arquivos de SO são ignorados pelo `.gitignore`.
