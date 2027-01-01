# language: pt
@requirement_REQ-RC16-R46 @rule_BR-RC16-R46 @rule_BR-RC16-art-8-par-5-base
Funcionalidade: Registrar incidentes de segurança e ações

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-005--cenario--identificacao-impacto-historico-comunicacao-medidas-prev--33616a27d0f4
  Cenário: identificacao_impacto_historico_comunicacao / medidas_prevencao_mitigacao_solucao_vinculadas
    Dado que os fatos documentados do recorte são {"incidente":"identificacao_impacto_historico_comunicacao","medidas":"medidas_prevencao_mitigacao_solucao_vinculadas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-005--cenario--identificacao-impacto-historico-comunicacao-encerrado-co--019e6052cc84
  Cenário: identificacao_impacto_historico_comunicacao / encerrado_com_lacuna_documentada
    Dado que os fatos documentados do recorte são {"incidente":"identificacao_impacto_historico_comunicacao","medidas":"encerrado_com_lacuna_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-005--cenario--identificacao-impacto-historico-comunicacao-medidas-nao--ed206ad13bb3
  Cenário: identificacao_impacto_historico_comunicacao / medidas_nao_documentadas
    Dado que os fatos documentados do recorte são {"incidente":"identificacao_impacto_historico_comunicacao","medidas":"medidas_nao_documentadas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-005--cenario--historico-associado-incidente-errado-medidas-prevencao-m--727e879c5347
  Cenário: historico_associado_incidente_errado / medidas_prevencao_mitigacao_solucao_vinculadas
    Dado que os fatos documentados do recorte são {"incidente":"historico_associado_incidente_errado","medidas":"medidas_prevencao_mitigacao_solucao_vinculadas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-005--cenario--historico-associado-incidente-errado-encerrado-com-lacun--9d3fb4296775
  Cenário: historico_associado_incidente_errado / encerrado_com_lacuna_documentada
    Dado que os fatos documentados do recorte são {"incidente":"historico_associado_incidente_errado","medidas":"encerrado_com_lacuna_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-005--cenario--historico-associado-incidente-errado-medidas-nao-documen--f891a019ab6e
  Cenário: historico_associado_incidente_errado / medidas_nao_documentadas
    Dado que os fatos documentados do recorte são {"incidente":"historico_associado_incidente_errado","medidas":"medidas_nao_documentadas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-005--cenario--informacao-incompleta-medidas-prevencao-mitigacao-soluca--309500cb367f
  Cenário: informacao_incompleta / medidas_prevencao_mitigacao_solucao_vinculadas
    Dado que os fatos documentados do recorte são {"incidente":"informacao_incompleta","medidas":"medidas_prevencao_mitigacao_solucao_vinculadas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-005--cenario--informacao-incompleta-encerrado-com-lacuna-documentada--bba7553f159f
  Cenário: informacao_incompleta / encerrado_com_lacuna_documentada
    Dado que os fatos documentados do recorte são {"incidente":"informacao_incompleta","medidas":"encerrado_com_lacuna_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-005--cenario--informacao-incompleta-medidas-nao-documentadas--41fec6e0af1e
  Cenário: informacao_incompleta / medidas_nao_documentadas
    Dado que os fatos documentados do recorte são {"incidente":"informacao_incompleta","medidas":"medidas_nao_documentadas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
