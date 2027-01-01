# language: pt
@requirement_REQ-RC17-R28 @rule_BR-RC17-R28
Funcionalidade: Encaminhamento de adequação contratual separado

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-004-inc-ii--cenario--fluxo-contratual-preserva-outras-lacunas--45b9443d35da
  Cenário: Fluxo contratual preserva outras lacunas
    Dado que os fatos documentados do recorte são {"contratoFundamento":"CONTRATO_E_FUNDAMENTO_ESPECIFICO_IDENTIFICADOS","registroAcompanhamento":"PRAZO_MEDIDAS_E_OUTRAS_LACUNAS_PRESERVADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-004-inc-ii--cenario--outra-lacuna-apagada-indevidamente--8cb59cbab17e
  Cenário: Outra lacuna apagada indevidamente
    Dado que os fatos documentados do recorte são {"contratoFundamento":"CONTRATO_E_FUNDAMENTO_ESPECIFICO_IDENTIFICADOS","registroAcompanhamento":"OUTRA_LACUNA_EXISTENTE_APAGADA_DO_REGISTRO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-004-inc-ii--cenario--prazo-ou-historico-nao-verificado--357ef5342ea9
  Cenário: Prazo ou histórico não verificado
    Dado que os fatos documentados do recorte são {"contratoFundamento":"CONTRATO_E_FUNDAMENTO_ESPECIFICO_IDENTIFICADOS","registroAcompanhamento":"PRAZO_MEDIDAS_OU_HISTORICO_NAO_VERIFICADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-004-inc-ii--cenario--contrato-nao-identificado--6889334b4cef
  Cenário: Contrato não identificado
    Dado que os fatos documentados do recorte são {"contratoFundamento":"CONTRATO_INDETERMINADO","registroAcompanhamento":"PRAZO_MEDIDAS_E_OUTRAS_LACUNAS_PRESERVADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-004-inc-ii--cenario--fundamento-ausente-apesar-de-relato-de-lacuna-apagada--e0a7a418e85f
  Cenário: Fundamento ausente apesar de relato de lacuna apagada
    Dado que os fatos documentados do recorte são {"contratoFundamento":"FUNDAMENTO_AUSENTE","registroAcompanhamento":"OUTRA_LACUNA_EXISTENTE_APAGADA_DO_REGISTRO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
