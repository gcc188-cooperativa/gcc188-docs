// Modelo de pôster científico com a identidade da UFLA.
//
// Não depende do abntyp: pôster não segue a NBR 14724. Toda medida é múltipla de
// `tamanho` (o corpo do texto), então o pôster escala inteiro ao mudar `tamanho`
// e `largura`/`altura`.
//
// Estrutura da página (de cima para baixo):
//   cabeçalho   faixa, título, subtítulo e logo/departamento
//   colunas     o corpo flui contínuo: o que não cabe no fim da 1ª vai para a 2ª
//   conclusão   largura total (opcional)
//   rodapé      logo, departamento e contato
// A altura das colunas é o que sobra da página depois de medir as demais partes.
#import "config.typ": padroes
#import "logo.typ": logo-ufla

/// Modelo de pôster em duas colunas.
///
/// ```typ
/// #show: poster-ufla.with(
///   titulo: [Título do \ pôster],
///   subtitulo: [Subtítulo],
///   departamento: "Departamento de Computação",
///   contato: "contato@ufla.br",
///   conclusao: [Texto da conclusão.],
/// )
///
/// = Introdução
/// Texto.
/// ```
///
/// No corpo, `=` cria uma seção (quadrado vermelho + título). Use `separador()`
/// para a linha entre seções e `+` para a lista numerada com números vermelhos.
///
/// - titulo (content): título; use `\` para quebrar linha
/// - subtitulo (content, none): subtítulo, em cinza sob o título
/// - departamento (str, content, none): sob a logo e no rodapé
/// - local (str, none): cidade/UF, sob o departamento
/// - contato (str, content, none): canto direito do rodapé
/// - conclusao (content, none): seção final em largura total
/// - titulo-conclusao (str): título da seção final
/// - logo (auto, content, none): `auto` usa a logo monocromática do pacote;
///   `none` omite a logo
/// - tamanho (length): corpo do texto; tudo no pôster é proporcional a ele
/// - largura (length): largura da página
/// - altura (length): altura da página
/// - cor (color): cor de destaque
/// - fonte (str, array): fonte(s) sem serifa, em ordem de preferência
/// -> content
#let poster-ufla(
  titulo: "",
  subtitulo: none,
  departamento: none,
  local: padroes.local,
  contato: none,
  conclusao: none,
  titulo-conclusao: "Conclusão",
  logo: auto,
  tamanho: 36pt,
  largura: 90cm,
  altura: 120cm,
  cor: rgb("#d0121b"),
  fonte: (
    "Outfit",
    "Inter",
    "Helvetica Neue",
    "Arial",
    "Liberation Sans",
    "DejaVu Sans",
  ),
  body,
) = {
  // --- medidas e cores -------------------------------------------------------
  let u = tamanho
  let tinta = rgb("#111111")
  let cinza = rgb("#58585b")
  let cinza-claro = rgb("#a9a9ad")
  let fundo = rgb("#f5f5f5")

  let margem-x = 2.9 * u
  let margem-topo = 1.4 * u
  let altura-faixa = 2.3 * u
  let margem-base = altura-faixa + 0.7 * u
  let espaco = 1 * u // entre cabeçalho, colunas, conclusão e rodapé
  let fio = 0.05 * u // espessura dos filetes

  // --- peças reutilizáveis ---------------------------------------------------
  let filete = line(length: 100%, stroke: fio + cinza)

  let marca(largura) = if logo == none { [] } else {
    logo-ufla(largura: largura, logo: logo, versao: "monocromatica")
  }

  // Título de seção: quadrado de destaque + texto grande em negrito.
  let secao(corpo) = block(
    sticky: true,
    above: 1.3 * u,
    below: 0.6 * u,
    width: 100%,
    {
      set text(size: 2.3em, weight: "bold")
      grid(
        columns: (auto, 1fr),
        column-gutter: 0.4em,
        align: horizon,
        rect(width: 0.35em, height: 0.95em, fill: cor), corpo,
      )
    },
  )

  // --- cabeçalho -------------------------------------------------------------
  let identificacao = (departamento, local)
    .filter(x => x != none)
    .join(linebreak())

  let cabecalho = stack(
    dir: ttb,
    grid(
      columns: (1fr, 25%),
      grid.vline(x: 1, stroke: fio + cinza),
      grid.cell(inset: (right: 1.2 * u, bottom: 0.7 * u), {
        rect(width: 18 * u, height: 1.2 * u, fill: cor)
        v(0.5 * u)
        {
          set text(size: 4.3em, weight: 800)
          set par(leading: 0.3em)
          titulo
        }
        if subtitulo != none {
          v(0.2 * u)
          text(size: 2.3em, fill: cinza, subtitulo)
        }
      }),
      grid.cell(inset: (left: 1.5 * u, bottom: 0.7 * u), align: horizon, {
        marca(85%)
        v(0.9 * u)
        text(size: 1.1em, identificacao)
      }),
    ),
    filete,
  )

  // --- conclusão (largura total) ---------------------------------------------
  let bloco-conclusao = if conclusao == none { none } else {
    stack(
      dir: ttb,
      spacing: 0.4 * u,
      filete,
      secao(titulo-conclusao),
      conclusao,
    )
  }

  // --- rodapé ----------------------------------------------------------------
  let rodape = stack(
    dir: ttb,
    filete,
    grid(
      columns: (1fr, 1fr, 1fr),
      align: center + horizon,
      inset: (x: 1 * u, y: 0.6 * u),
      grid.vline(x: 1, stroke: fio + cinza),
      grid.vline(x: 2, stroke: fio + cinza),
      grid.cell(align: left + horizon, inset: (left: 0pt, rest: 0.6 * u), marca(
        5 * u,
      )),
      departamento,
      contato,
    ),
  )

  // --- estilo do documento ---------------------------------------------------
  set page(
    width: largura,
    height: altura,
    margin: (x: margem-x, top: margem-topo, bottom: margem-base),
    fill: fundo,
    background: align(bottom, rect(
      width: 100%,
      height: altura-faixa,
      fill: cor,
    )),
  )
  set text(font: fonte, size: tamanho, fill: tinta, lang: "pt", region: "br")
  set par(spacing: 1 * u, justify: false)

  show heading.where(level: 1): it => secao(it.body)
  show heading.where(level: 2): it => block(
    sticky: true,
    above: 1 * u,
    below: 0.4 * u,
    text(size: 1.3em, weight: "bold", it.body),
  )

  set enum(
    numbering: n => text(fill: cor, weight: "bold")[#n],
    indent: 0pt,
    body-indent: 0.7em,
    spacing: 0.7em,
  )
  set list(
    marker: box(width: 0.4em, height: 0.4em, fill: cor),
    indent: 0pt,
    body-indent: 0.7em,
  )

  set figure(gap: 0.7em)
  set figure.caption(separator: [. ])
  show figure.caption: it => align(left, text(size: 0.85em, {
    strong[#it.supplement #it.counter.display(it.numbering)#it.separator]
    emph(it.body)
  }))
  show figure.where(kind: table): set figure.caption(position: top)

  set table(
    columns: (1fr,) * 4,
    align: center + horizon,
    inset: 0.5em,
    stroke: 0.04 * u + cinza-claro,
    fill: (_, y) => if y == 0 { rgb("#dcdcde") },
  )

  // --- montagem --------------------------------------------------------------
  // Mede cabeçalho, conclusão e rodapé; as colunas ficam com o resto da página.
  context {
    let w = largura - 2 * margem-x
    let medir(c) = measure(block(width: w, c)).height

    let h-util = altura - margem-topo - margem-base
    let h-conclusao = if bloco-conclusao == none { 0pt } else {
      medir(bloco-conclusao)
    }
    let lacunas = if bloco-conclusao == none { 2 } else { 3 }
    let h-colunas = calc.max(
      h-util
        - medir(cabecalho)
        - h-conclusao
        - medir(rodape)
        - lacunas * espaco
        - 1pt,
      0pt,
    )

    stack(
      dir: ttb,
      cabecalho,
      v(espaco),
      block(width: 100%, height: h-colunas, {
        place(top + center, line(
          angle: 90deg,
          length: h-colunas,
          stroke: fio + cinza,
        ))
        columns(2, gutter: 3 * u, body)
      }),
      v(espaco),
      ..if bloco-conclusao != none { (bloco-conclusao, v(espaco)) },
      rodape,
    )
  }
}

/// Filete horizontal entre seções de uma coluna.
///
/// - cor (color): cor do filete
/// -> content
#let separador(cor: rgb("#58585b")) = {
  v(0.3em)
  line(length: 100%, stroke: 0.05em + cor)
  v(0.3em)
}
