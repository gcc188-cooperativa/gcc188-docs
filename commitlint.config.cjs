// Conventional Commits com a pasta como escopo, ex.: docs(requisitos): atualizar levantamento (RF-USR-01)
// Tipos alinhados à seção "Fluxo de trabalho" do README. `hotfix` é aceito para correções de
// documentação publicada; `feature` (nome do ramo) nunca é tipo de commit.
module.exports = {
  extends: ['@commitlint/config-conventional'],
  rules: {
    'type-enum': [2, 'always', ['feat', 'fix', 'docs', 'chore', 'ci', 'test', 'hotfix', 'build', 'perf', 'refactor', 'style', 'revert']],
    'scope-enum': [2, 'always', ['requisitos', 'prototipo', 'design', 'padroes', 'ci', 'deps', 'docs']],
    'header-max-length': [2, 'always', 100],
    // Dependabot inclui tabelas e URLs no corpo; não há limite de largura no
    // Conventional Commits e o wrap manual quebra a renderização no GitHub.
    'body-max-line-length': [0, 'always'],
  },
};
