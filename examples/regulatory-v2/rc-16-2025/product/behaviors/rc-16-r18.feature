# language: pt
@requirement_REQ-RC16-R18 @rule_BR-RC16-R18
Funcionalidade: Controlar origem ou destino da transação

  @scenario_SCN-RC16-R18-01
  Cenário: Ao menos um extremo pertinente comprovado
    Dado que extremosPagamento é "CONTA_CLIENTE_PRESTADORA_CONFIRMADA"
    Quando a condição do recorte é avaliada
    Então o resultado deve ser "CONDICAO_ATENDIDA_NO_RECORTE"

  @scenario_SCN-RC16-R18-02
  Cenário: Dois extremos confirmadamente não pertinentes
    Dado que extremosPagamento é "AMBOS_EXTREMOS_DIVERGENTES"
    Quando a condição do recorte é avaliada
    Então o resultado deve ser "CONDICAO_NAO_ATENDIDA"

  @scenario_SCN-RC16-R18-03
  Cenário: Vínculo dos extremos não demonstrado
    Dado que extremosPagamento é "VINCULO_INCONCLUSIVO"
    Quando a condição do recorte é avaliada
    Então o resultado deve ser "REVISAR_EVIDENCIA"
