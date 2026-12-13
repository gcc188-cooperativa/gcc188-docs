// Logo da universidade.
//
// A logo vem de `assets/logo-ufla.svg` (hoje um placeholder). Para usar a real:
//   1. substitua `assets/logo-ufla.svg` mantendo o nome; ou
//   2. coloque outro arquivo em `assets/` e mude `arquivo-logo` abaixo; ou
//   3. passe `logo: image("minha-logo.png")` em qualquer função, só naquele documento.
#import "config.typ": padroes

/// Caminho das logos dentro do pacote (relativo a este arquivo).
#let ufla-colorida-chapada = "../assets/ufla-colorida-chapada.svg"
#let ufla-colorida = "../assets/ufla-colorida.svg"
#let ufla-monocromatica = "../assets/ufla-monocromatica.svg"

/// Versões da logo do pacote, por nome.
#let versoes-logo = (
  colorida: ufla-colorida,
  chapada: ufla-colorida-chapada,
  monocromatica: ufla-monocromatica,
)

/// Logo da UFLA como conteúdo.
///
/// - largura (length): largura da imagem
/// - logo (auto, content): `auto` usa a logo do pacote; ou um conteúdo próprio,
///   por exemplo `image("logo.png")`, usado como está
/// - versao (str): qual logo do pacote usar com `logo: auto`: `"colorida"`,
///   `"chapada"` ou `"monocromatica"`
/// -> content
#let logo-ufla(
  largura: padroes.largura-logo,
  logo: auto,
  versao: "colorida",
) = {
  if logo == auto { image(versoes-logo.at(versao), width: largura) } else {
    logo
  }
}

/// Logo seguida do nome da instituição, para passar como `instituicao:` de
/// `capa()` ou `report-cover()` do abntyp (que aplicam caixa-alta e negrito).
///
/// - instituicao (str, content): nome da instituição
/// - largura (length): largura da logo
/// - logo (auto, content): ver `logo-ufla`
/// -> content
#let com-logo(instituicao, largura: padroes.largura-logo, logo: auto) = [
  #logo-ufla(largura: largura, logo: logo) \
  #v(0.4cm)
  #instituicao
]
