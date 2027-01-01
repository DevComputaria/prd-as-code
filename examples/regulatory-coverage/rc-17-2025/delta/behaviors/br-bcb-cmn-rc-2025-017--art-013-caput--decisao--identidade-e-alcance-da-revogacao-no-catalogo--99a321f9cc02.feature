# language: pt
@requirement_REQ-RC17-R35 @rule_BR-RC17-R35
Funcionalidade: Identidade e alcance da revogação no catálogo

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-013-caput--cenario--artigo-8-e-historico-preservados--a13e66fbd36a
  Cenário: Artigo 8 e histórico preservados
    Dado que os fatos documentados do recorte são {"referenciaRevogacao":"ATO_ARTIGO_E_FONTE_IDENTIFICADOS","alcanceRegistro":"ARTIGO_8_COM_HISTORICO_PRESERVADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-013-caput--cenario--ato-inteiro-indevidamente-revogado--39d45099e75a
  Cenário: Ato inteiro indevidamente revogado
    Dado que os fatos documentados do recorte são {"referenciaRevogacao":"ATO_ARTIGO_E_FONTE_IDENTIFICADOS","alcanceRegistro":"ATO_INTEIRO_MARCADO_REVOGADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-013-caput--cenario--historico-nao-avaliado--c56101edc200
  Cenário: Histórico não avaliado
    Dado que os fatos documentados do recorte são {"referenciaRevogacao":"ATO_ARTIGO_E_FONTE_IDENTIFICADOS","alcanceRegistro":"ALCANCE_OU_HISTORICO_NAO_AVALIADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-013-caput--cenario--fonte-ausente--af828ae316a4
  Cenário: Fonte ausente
    Dado que os fatos documentados do recorte são {"referenciaRevogacao":"FONTE_AUSENTE","alcanceRegistro":"ARTIGO_8_COM_HISTORICO_PRESERVADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-013-caput--cenario--identidade-incerta--59e3cb3b786a
  Cenário: Identidade incerta
    Dado que os fatos documentados do recorte são {"referenciaRevogacao":"IDENTIDADE_INDETERMINADA","alcanceRegistro":"ATO_INTEIRO_MARCADO_REVOGADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
