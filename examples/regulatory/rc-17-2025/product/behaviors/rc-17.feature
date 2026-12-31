# language: pt
@requirement_REQ-RC17-R03 @rule_BR-RC17-R03
Funcionalidade: Registrar e encaminhar triagem de nomenclatura

  @scenario_SCN-RC17-01
  Cenário: Indício não autorizado
    Dado que avaliacao é "INDICIO_NAO_AUTORIZADA"
    Quando a triagem do recorte é avaliada
    Então o resultado deve ser "REVISAO_PRIORITARIA"

  @scenario_SCN-RC17-02
  Cenário: Semelhança ambígua
    Dado que avaliacao é "AMBIGUA"
    Quando a triagem do recorte é avaliada
    Então o resultado deve ser "REVISAR_AMBIGUIDADE"

  @scenario_SCN-RC17-03
  Cenário: Evidência ausente
    Dado que avaliacao é "SEM_EVIDENCIA"
    Quando a triagem do recorte é avaliada
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-RC17-04
  Cenário: Sem indício no recorte
    Dado que avaliacao é "SEM_INDICIO"
    Quando a triagem do recorte é avaliada
    Então o resultado deve ser "REGISTRAR_SEM_INDICIO"
