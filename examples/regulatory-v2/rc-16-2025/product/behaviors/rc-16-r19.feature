# language: pt
@requirement_REQ-RC16-R19 @rule_BR-RC16-R19
Funcionalidade: Verificar devedor de crédito

  @scenario_SCN-RC16-R19-01
  Cenário: Cliente confirmado como devedor da operação
    Dado que devedor é "CLIENTE_CONFIRMADO"
    Quando a condição do recorte é avaliada
    Então o resultado deve ser "CONDICAO_ATENDIDA_NO_RECORTE"

  @scenario_SCN-RC16-R19-02
  Cenário: Devedor confirmado distinto do cliente
    Dado que devedor é "OUTRO_DEVEDOR_CONFIRMADO"
    Quando a condição do recorte é avaliada
    Então o resultado deve ser "CONDICAO_NAO_ATENDIDA"

  @scenario_SCN-RC16-R19-03
  Cenário: Vínculo do devedor não demonstrado
    Dado que devedor é "VINCULO_INCONCLUSIVO"
    Quando a condição do recorte é avaliada
    Então o resultado deve ser "REVISAR_EVIDENCIA"
