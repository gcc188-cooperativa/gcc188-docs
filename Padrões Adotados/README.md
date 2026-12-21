# Padrões Adotados

Índice dos padrões seguidos no projeto. **Todo o conteúdo já existe** nos documentos de referência — esta pasta o organiza e aponta onde cada padrão vive (nada é duplicado).

## Especificação e verificação de requisitos

Itens #5 e #16 da lista de tarefas da disciplina:

| Padrão | Onde está |
|---|---|
| Organização e nomenclatura: `RF-<módulo>-NN`, `RNF-NN`, `RN-NN`, `CA-NN`; todo requisito iniciado por verbo no infinitivo; prioridade E/I/D; atores e rastreabilidade às regras de negócio (norma ISO/IEC/IEEE 29148) | *Levantamento de Requisitos*, caps. 1, 3, 5–8 e 11 |
| Regras de negócio RN01–RN15 citadas por cada requisito funcional | *Levantamento de Requisitos*, cap. 5 |
| Critérios de aceitação objetivos (dado–quando–então, CA-01–CA-15) | *Levantamento de Requisitos*, cap. 12; CA-11 a CA-15 detalhados no *Design*, cap. 13.2 |
| Rastreabilidade decisão ↔ requisito ↔ qualidade (registro D## / Q##) | *Levantamento de Requisitos*, cap. 3; *Design*, cap. 2.3 |

## Engenharia e código

| Padrão | Onde está |
|---|---|
| Convenções da API REST (recursos, verbos, códigos, RFC 9457, paginação, _snake_case_, `cookieAuth` e CSRF) | *Levantamento de Requisitos*, cap. 10; *Design*, cap. 5.2 |
| Conventional Commits `tipo(escopo): descrição (RF-xxx-NN)`, política de ramos e proteções | *Design*, cap. 4 |
| Arquitetura em camadas por módulo e regras ArchUnit (A1, A2, A3, A5 e A6; A4 não aplicada por associações JPA entre módulos) | *Design*, cap. 6.2 |
| Banco de dados: PostgreSQL 18, migrações versionadas e imutáveis (Flyway), tabela técnica de sessão e concorrência otimista | *Design*, caps. 7 e 8 |
| Regras de codificação RC01–RC06 (notação, documentação, formatação, SOLID, Clean Code e regras de domínio) | *Design*, cap. 17 |
