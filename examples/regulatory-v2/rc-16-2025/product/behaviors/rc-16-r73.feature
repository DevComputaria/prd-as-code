# language: pt
@requirement_REQ-RC16-R73 @rule_BR-RC16-R73
Funcionalidade: Identificar tipos vedados nos dois papéis

  @scenario_SCN-RC16-R73-01
  Cenário: Entidade é confederação de serviço constituída por cooperativas centrais de crédito
    Dado que tipoInstituicao é "CONFEDERACAO_SERVICO_CENTRAIS_CREDITO"
    Quando a condição do recorte é avaliada
    Então o resultado deve ser "VEDACAO_IDENTIFICADA"

  @scenario_SCN-RC16-R73-02
  Cenário: Entidade é administradora de consórcio
    Dado que tipoInstituicao é "ADMINISTRADORA_CONSORCIO"
    Quando a condição do recorte é avaliada
    Então o resultado deve ser "VEDACAO_IDENTIFICADA"

  @scenario_SCN-RC16-R73-03
  Cenário: Outro tipo institucional confirmado
    Dado que tipoInstituicao é "OUTRO_TIPO_CONFIRMADO"
    Quando a condição do recorte é avaliada
    Então o resultado deve ser "SEM_VEDACAO_NESTE_RECORTE"

  @scenario_SCN-RC16-R73-04
  Cenário: Tipo institucional indeterminado
    Dado que tipoInstituicao é "TIPO_INDETERMINADO"
    Quando a condição do recorte é avaliada
    Então o resultado deve ser "REVISAR_EVIDENCIA"
