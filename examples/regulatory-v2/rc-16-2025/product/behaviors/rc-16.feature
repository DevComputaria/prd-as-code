# language: pt
@requirement_REQ-RC16-R16 @rule_BR-RC16-R16
Funcionalidade: Verificar titularidade no fluxo BaaS

  @scenario_SCN-RC16-01
  Cenário: Titularidade confirmada
    Dado que titularidade é "CONFIRMADA"
    Quando a triagem do recorte é avaliada
    Então o resultado deve ser "CONDICAO_ATENDIDA"

  @scenario_SCN-RC16-02
  Cenário: Titularidade divergente
    Dado que titularidade é "DIVERGENTE"
    Quando a triagem do recorte é avaliada
    Então o resultado deve ser "CONDICAO_NAO_ATENDIDA"

  @scenario_SCN-RC16-03
  Cenário: Titularidade sem evidência
    Dado que titularidade é "INCONCLUSIVA"
    Quando a triagem do recorte é avaliada
    Então o resultado deve ser "REVISAR_EVIDENCIA"
