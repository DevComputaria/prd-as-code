# language: pt
@requirement_REQ-RC17-R10 @rule_BR-RC17-R10 @rule_BR-RC17-art-5-par-2-base
Funcionalidade: Identidade do agente da apresentação

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-par-002--cenario--apresentacao-pelo-conglomerado-com-vinculo-comprovado--e2f236544125
  Cenário: Apresentação pelo conglomerado com vínculo comprovado
    Dado que os fatos documentados do recorte são {"agenteDaApresentacao":"CONGLOMERADO_IDENTIFICADO_COMO_AGENTE","vinculoTermo":"TERMO_INSTITUICAO_AUTORIZACAO_E_COMPOSICAO_REFERENCIADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-par-002--cenario--referencia-comprovadamente-externa-ao-conglomerado--2303ee6c93ad
  Cenário: Referência comprovadamente externa ao conglomerado
    Dado que os fatos documentados do recorte são {"agenteDaApresentacao":"CONGLOMERADO_IDENTIFICADO_COMO_AGENTE","vinculoTermo":"TERMO_REFERENCIA_INSTITUICAO_NAO_INTEGRANTE_COMPROVADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-par-002--cenario--vinculo-sem-comprovacao--c7d91d68c936
  Cenário: Vínculo sem comprovação
    Dado que os fatos documentados do recorte são {"agenteDaApresentacao":"CONGLOMERADO_IDENTIFICADO_COMO_AGENTE","vinculoTermo":"VINCULO_OU_AUTORIZACAO_SEM_PROVA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-par-002--cenario--agente-e-integrante-e-exige-analise-de-hipotese-distinta--b012fc1711c4
  Cenário: Agente é integrante e exige análise de hipótese distinta
    Dado que os fatos documentados do recorte são {"agenteDaApresentacao":"INSTITUICAO_INTEGRANTE_COMO_AGENTE","vinculoTermo":"TERMO_INSTITUICAO_AUTORIZACAO_E_COMPOSICAO_REFERENCIADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-par-002--cenario--agente-incerto-apesar-de-indicacao-externa--cd23fd2dfe9a
  Cenário: Agente incerto apesar de indicação externa
    Dado que os fatos documentados do recorte são {"agenteDaApresentacao":"AGENTE_INDETERMINADO","vinculoTermo":"TERMO_REFERENCIA_INSTITUICAO_NAO_INTEGRANTE_COMPROVADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
