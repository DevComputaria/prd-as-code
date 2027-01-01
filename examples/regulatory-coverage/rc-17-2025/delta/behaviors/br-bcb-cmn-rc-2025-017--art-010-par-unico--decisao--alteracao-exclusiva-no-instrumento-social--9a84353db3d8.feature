# language: pt
@requirement_REQ-RC17-R32 @rule_BR-RC17-R32 @rule_BR-RC17-art-10-par-unico-base
Funcionalidade: Alteração exclusiva no instrumento social

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-010-par-unico--cenario--comparacao-identifica-apenas-nome--c33e2a5d323d
  Cenário: Comparação identifica apenas nome
    Dado que os fatos documentados do recorte são {"versoesInstrumento":"ANTERIOR_PROPOSTA_E_MOTIVO_IDENTIFICADOS","diferencaInstrumento":"SOMENTE_NOME_IDENTIFICADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-010-par-unico--cenario--comparacao-identifica-clausula-adicional--ce7dd86b1de6
  Cenário: Comparação identifica cláusula adicional
    Dado que os fatos documentados do recorte são {"versoesInstrumento":"ANTERIOR_PROPOSTA_E_MOTIVO_IDENTIFICADOS","diferencaInstrumento":"ALTERACAO_ADICIONAL_IDENTIFICADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-010-par-unico--cenario--diferencas-nao-determinadas--82600df61412
  Cenário: Diferenças não determinadas
    Dado que os fatos documentados do recorte são {"versoesInstrumento":"ANTERIOR_PROPOSTA_E_MOTIVO_IDENTIFICADOS","diferencaInstrumento":"COMPARACAO_INCONCLUSIVA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-010-par-unico--cenario--versao-anterior-ausente--31e95fa8f643
  Cenário: Versão anterior ausente
    Dado que os fatos documentados do recorte são {"versoesInstrumento":"VERSAO_AUSENTE","diferencaInstrumento":"SOMENTE_NOME_IDENTIFICADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-010-par-unico--cenario--motivo-ausente--69e90d1a0a8c
  Cenário: Motivo ausente
    Dado que os fatos documentados do recorte são {"versoesInstrumento":"MOTIVO_NAO_DOCUMENTADO","diferencaInstrumento":"ALTERACAO_ADICIONAL_IDENTIFICADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
