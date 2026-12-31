# language: pt
@requirement_REQ-RC17-R12 @rule_BR-RC17-R12
Funcionalidade: Triagem de domínio em comunicação eletrônica

  @scenario_SCN-RC17-R12-01
  Cenário: Domínio próprio confirmado por evidência revisada
    Dado que a avaliação documentada de resultadoDominio é "PROPRIO_CONFIRMADO"
    Quando a triagem do recorte é avaliada
    Então o resultado deve ser "CONDICAO_DOCUMENTADA"

  @scenario_SCN-RC17-R12-02
  Cenário: Domínio avaliado como divergente
    Dado que a avaliação documentada de resultadoDominio é "DOMINIO_DIVERGENTE"
    Quando a triagem do recorte é avaliada
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-RC17-R12-03
  Cenário: Propriedade ou escopo do domínio inconclusivos
    Dado que a avaliação documentada de resultadoDominio é "INCONCLUSIVO"
    Quando a triagem do recorte é avaliada
    Então o resultado deve ser "REVISAR_EVIDENCIA"
