# language: pt
@requirement_REQ-RC17-R06 @rule_BR-RC17-R06 @rule_BR-RC17-art-3-par-2-base
Funcionalidade: Identificação do sistema cooperativo na nomenclatura

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-003-par-002--cenario--termo-aponta-sistema-cuja-filiacao-consta--4ae3b742515c
  Cenário: Termo aponta sistema cuja filiação consta
    Dado que os fatos documentados do recorte são {"registroFiliacao":"INSTITUICAO_SISTEMA_E_FILIACAO_REFERENCIADOS","termoNomenclatura":"TERMO_IDENTIFICA_SISTEMA_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-003-par-002--cenario--termo-aponta-sistema-distinto--36c81dfee77e
  Cenário: Termo aponta sistema distinto
    Dado que os fatos documentados do recorte são {"registroFiliacao":"INSTITUICAO_SISTEMA_E_FILIACAO_REFERENCIADOS","termoNomenclatura":"TERMO_IDENTIFICA_OUTRO_SISTEMA_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-003-par-002--cenario--termo-sem-avaliacao--c942818ed360
  Cenário: Termo sem avaliação
    Dado que os fatos documentados do recorte são {"registroFiliacao":"INSTITUICAO_SISTEMA_E_FILIACAO_REFERENCIADOS","termoNomenclatura":"PERTINENCIA_NAO_AVALIADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-003-par-002--cenario--filiacao-ausente-embora-termo-alegado--cfa4a0580199
  Cenário: Filiação ausente embora termo alegado
    Dado que os fatos documentados do recorte são {"registroFiliacao":"FILIACAO_AUSENTE","termoNomenclatura":"TERMO_IDENTIFICA_SISTEMA_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-003-par-002--cenario--sistema-indeterminado-apesar-de-termo-divergente--5861c47bad72
  Cenário: Sistema indeterminado apesar de termo divergente
    Dado que os fatos documentados do recorte são {"registroFiliacao":"SISTEMA_INDETERMINADO","termoNomenclatura":"TERMO_IDENTIFICA_OUTRO_SISTEMA_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
