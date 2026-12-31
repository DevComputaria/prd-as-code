# language: pt
@requirement_REQ-RC16-R54 @rule_BR-RC16-R54
Funcionalidade: Proibir acesso ou fornecimento de dados SCR

  @scenario_SCN-RC16-R54-01
  Cenário: Acesso ou fornecimento de SCR identificado
    Dado que acessoOuFornecimentoSCR é "IDENTIFICADO"
    Quando a condição do recorte é avaliada
    Então o resultado deve ser "VEDACAO_IDENTIFICADA"

  @scenario_SCN-RC16-R54-02
  Cenário: Ausência de acesso e fornecimento comprovada
    Dado que acessoOuFornecimentoSCR é "AUSENCIA_COMPROVADA"
    Quando a condição do recorte é avaliada
    Então o resultado deve ser "CONDICAO_ATENDIDA_NO_RECORTE"

  @scenario_SCN-RC16-R54-03
  Cenário: Origem ou acesso aos dados indeterminado
    Dado que acessoOuFornecimentoSCR é "EVIDENCIA_INSUFICIENTE"
    Quando a condição do recorte é avaliada
    Então o resultado deve ser "REVISAR_EVIDENCIA"
