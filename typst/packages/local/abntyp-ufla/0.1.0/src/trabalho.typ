// Modelo de trabalho acadêmico/exercício (NBR 14724) com logo da UFLA.
#import "@preview/abntyp:0.7.0": capa, dados, folha-rosto, normas-abnt, sumario
#import "config.typ": padroes
#import "logo.typ": com-logo

/// Capa ABNT com a logo no topo. Os parâmetros não informados vêm de `dados()`.
///
/// - disciplina (str, none): linha extra sob a instituição (disciplina ou unidade)
/// - logo (auto, content): logo própria (padrão: a do pacote)
/// - largura-logo (length): largura da logo
/// -> content
#let capa-ufla(
  instituicao: padroes.instituicao,
  disciplina: none,
  autor: none,
  titulo: none,
  subtitulo: none,
  local: padroes.local,
  ano: none,
  logo: auto,
  largura-logo: padroes.largura-logo,
) = capa(
  instituicao: com-logo(instituicao, largura: largura-logo, logo: logo),
  faculdade: disciplina,
  autor: autor,
  titulo: titulo,
  subtitulo: subtitulo,
  local: local,
  ano: ano,
)

/// Modelo de trabalho acadêmico: metadados, normas ABNT, capa com logo, folha de
/// rosto, sumário e corpo.
///
/// ```typ
/// #show: trabalho-ufla.with(
///   titulo: "Exercício de SWEBOK",
///   disciplina: "Engenharia de Software – GCC188",
///   professor: "Fulano de Tal",
///   natureza: "Exercício previsto no plano de curso",
/// )
/// ```
///
/// - titulo (str): título do trabalho
/// - subtitulo (str, none): subtítulo
/// - autor (str): autor
/// - disciplina (str, none): disciplina ou unidade (sob a instituição, na capa)
/// - professor (str, none): sai como "Orientador:" na folha de rosto
/// - instituicao (str): instituição
/// - local (str): cidade
/// - ano (int): ano
/// - natureza (str): texto da natureza do trabalho (folha de rosto)
/// - objetivo (str, none): objetivo (folha de rosto)
/// - logo (auto, content): logo própria (padrão: a do pacote)
/// - largura-logo (length): largura da logo
/// - com-folha-rosto (bool): inclui a folha de rosto
/// - com-sumario (bool): inclui o sumário
/// - fonte (str): fonte do texto
/// - arquivo-bibliografia (str, none): `read("referencias.bib")` para gerar as
///   referências no fim do documento
/// -> content
#let trabalho-ufla(
  titulo: "",
  subtitulo: none,
  autor: none,
  disciplina: none,
  professor: none,
  instituicao: padroes.instituicao,
  local: padroes.local,
  ano: datetime.today().year(),
  natureza: "Trabalho acadêmico",
  objetivo: none,
  logo: auto,
  largura-logo: padroes.largura-logo,
  com-folha-rosto: true,
  com-sumario: true,
  fonte: "Times New Roman",
  arquivo-bibliografia: none,
  body,
) = {
  show: dados.with(
    titulo: titulo,
    subtitulo: subtitulo,
    autor: autor,
    instituicao: instituicao,
    faculdade: disciplina,
    local: local,
    ano: ano,
    natureza: natureza,
    objetivo: objetivo,
    orientador: professor,
  )
  show: normas-abnt.with(
    fonte: fonte,
    arquivo-bibliografia: arquivo-bibliografia,
  )

  capa-ufla(
    instituicao: instituicao,
    disciplina: disciplina,
    autor: autor,
    titulo: titulo,
    subtitulo: subtitulo,
    local: local,
    ano: ano,
    logo: logo,
    largura-logo: largura-logo,
  )
  if com-folha-rosto { folha-rosto() }
  if com-sumario { sumario() }
  body
}
