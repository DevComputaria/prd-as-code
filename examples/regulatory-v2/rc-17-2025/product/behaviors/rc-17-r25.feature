# language: pt
@requirement_REQ-RC17-R25 @rule_BR-RC17-R25
Funcionalidade: Triagem da apresentação do plano em 120 dias

  @scenario_SCN-RC17-R25-01
  Cenário: Apresentação no prazo avaliada com comprovante
    Dado que a avaliação documentada de resultadoPrazo é "APRESENTACAO_NO_PRAZO"
    Quando a triagem do recorte é avaliada
    Então o resultado deve ser "CONDICAO_DOCUMENTADA"

  @scenario_SCN-RC17-R25-02
  Cenário: Apresentação avaliada fora do prazo
    Dado que a avaliação documentada de resultadoPrazo é "APRESENTACAO_FORA_PRAZO"
    Quando a triagem do recorte é avaliada
    Então o resultado deve ser "REVISAR_ATRASO"

  @scenario_SCN-RC17-R25-03
  Cenário: Comprovante ausente ou contagem não determinada
    Dado que a avaliação documentada de resultadoPrazo é "INCONCLUSIVO"
    Quando a triagem do recorte é avaliada
    Então o resultado deve ser "REVISAR_EVIDENCIA"
