# language: pt
@requirement_REQ-RC17-R16 @rule_BR-RC17-R16
Funcionalidade: Cobertura de apresentação de parceiro

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--tres-referencias-com-vinculo-identificado--c0ba47cc1b41
  Cenário: Três referências com vínculo identificado
    Dado que os fatos documentados do recorte são {"vinculoCanal":"CONTRATO_INSTITUICAO_CANAL_IDENTIFICADOS","referenciasIncisos":"TRES_RESULTADOS_REFERENCIADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--resultado-de-inciso-omitido--1ae0246e475d
  Cenário: Resultado de inciso omitido
    Dado que os fatos documentados do recorte são {"vinculoCanal":"CONTRATO_INSTITUICAO_CANAL_IDENTIFICADOS","referenciasIncisos":"RESULTADO_OMITIDO_COMPROVADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--avaliacao-incompleta--4c79cbee3a9f
  Cenário: Avaliação incompleta
    Dado que os fatos documentados do recorte são {"vinculoCanal":"CONTRATO_INSTITUICAO_CANAL_IDENTIFICADOS","referenciasIncisos":"AVALIACAO_INCOMPLETA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--vinculo-contratual-incerto--4fbd2e8f8027
  Cenário: Vínculo contratual incerto
    Dado que os fatos documentados do recorte são {"vinculoCanal":"CONTRATO_INDETERMINADO","referenciasIncisos":"TRES_RESULTADOS_REFERENCIADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--conteudo-inacessivel--65617ddd9803
  Cenário: Conteúdo inacessível
    Dado que os fatos documentados do recorte são {"vinculoCanal":"CONTEUDO_INACESSIVEL","referenciasIncisos":"RESULTADO_OMITIDO_COMPROVADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
