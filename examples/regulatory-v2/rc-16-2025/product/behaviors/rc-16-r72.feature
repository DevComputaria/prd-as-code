# language: pt
@requirement_REQ-RC16-R72 @rule_BR-RC16-R72
Funcionalidade: Identificar tipos vedados como prestadora

  @scenario_SCN-RC16-R72-01
  Cenário: Prestadora é cooperativa de crédito
    Dado que tipoPrestadora é "COOPERATIVA_CREDITO"
    Quando a condição do recorte é avaliada
    Então o resultado deve ser "VEDACAO_IDENTIFICADA"

  @scenario_SCN-RC16-R72-02
  Cenário: Prestadora é sociedade de arrendamento mercantil
    Dado que tipoPrestadora é "SOCIEDADE_ARRENDAMENTO"
    Quando a condição do recorte é avaliada
    Então o resultado deve ser "VEDACAO_IDENTIFICADA"

  @scenario_SCN-RC16-R72-03
  Cenário: Outro tipo institucional confirmado
    Dado que tipoPrestadora é "OUTRO_TIPO_CONFIRMADO"
    Quando a condição do recorte é avaliada
    Então o resultado deve ser "SEM_VEDACAO_NESTE_RECORTE"

  @scenario_SCN-RC16-R72-04
  Cenário: Tipo institucional indeterminado
    Dado que tipoPrestadora é "TIPO_INDETERMINADO"
    Quando a condição do recorte é avaliada
    Então o resultado deve ser "REVISAR_EVIDENCIA"
