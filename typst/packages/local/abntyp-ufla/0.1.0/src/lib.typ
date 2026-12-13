// abntyp-ufla — ponto de entrada.
//
// Reexporta TODO o abntyp (templates, citações, referências...) e acrescenta a
// identidade UFLA. Basta trocar o import do abntyp por este:
//
//   #import "@local/abntyp-ufla:0.1.0": *
//
// Estrutura:
//   src/config.typ    valores padrão (instituição, local, autor, ano)
//   src/logo.typ      logo da UFLA (`logo-ufla`, `com-logo`)
//   src/trabalho.typ  modelo `trabalho-ufla` e `capa-ufla`
//   src/poster.typ    modelo `poster-ufla` e `separador`
//   assets/           arquivos estáticos (logo)

// Versão do abntyp em que esta extensão se apoia (única linha a mudar ao atualizar)
#import "@preview/abntyp:0.7.0": *

#import "config.typ": padroes
#import "logo.typ": com-logo, logo-ufla
#import "trabalho.typ": capa-ufla, trabalho-ufla
#import "poster.typ": poster-ufla, separador
