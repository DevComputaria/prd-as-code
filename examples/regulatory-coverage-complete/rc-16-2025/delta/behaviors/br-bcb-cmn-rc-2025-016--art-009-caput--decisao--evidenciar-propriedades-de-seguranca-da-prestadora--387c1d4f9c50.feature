# language: pt
@requirement_REQ-RC16-R49 @rule_BR-RC16-R49 @rule_BR-RC16-art-9-caput-base @rule_BR-RC16-art-9-caput-reliability @rule_BR-RC16-art-9-caput-integrity @rule_BR-RC16-art-9-caput-availability @rule_BR-RC16-art-9-caput-security @rule_BR-RC16-art-9-caput-confidentiality @rule_BR-RC16-art-9-caput-regulation
Funcionalidade: Evidenciar propriedades de segurança da prestadora

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--cinco-dimensoes-e-regulacao-com-responsaveis-evidencias--09e3a85664ed
  Cenário: cinco_dimensoes_e_regulacao_com_responsaveis / evidencias_distintas_por_dimensao
    Dado que os fatos documentados do recorte são {"dimensoes":"cinco_dimensoes_e_regulacao_com_responsaveis","evidencias":"evidencias_distintas_por_dimensao"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--cinco-dimensoes-e-regulacao-com-responsaveis-disponibili--b95b6dcedbca
  Cenário: cinco_dimensoes_e_regulacao_com_responsaveis / disponibilidade_usada_como_prova_sigilo
    Dado que os fatos documentados do recorte são {"dimensoes":"cinco_dimensoes_e_regulacao_com_responsaveis","evidencias":"disponibilidade_usada_como_prova_sigilo"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--cinco-dimensoes-e-regulacao-com-responsaveis-evidencia-n--27118920bab5
  Cenário: cinco_dimensoes_e_regulacao_com_responsaveis / evidencia_nao_revisada
    Dado que os fatos documentados do recorte são {"dimensoes":"cinco_dimensoes_e_regulacao_com_responsaveis","evidencias":"evidencia_nao_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--dimensao-confirmadamente-omitida-evidencias-distintas-po--dac095692ca4
  Cenário: dimensao_confirmadamente_omitida / evidencias_distintas_por_dimensao
    Dado que os fatos documentados do recorte são {"dimensoes":"dimensao_confirmadamente_omitida","evidencias":"evidencias_distintas_por_dimensao"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--dimensao-confirmadamente-omitida-disponibilidade-usada-c--e12c2a7f85d7
  Cenário: dimensao_confirmadamente_omitida / disponibilidade_usada_como_prova_sigilo
    Dado que os fatos documentados do recorte são {"dimensoes":"dimensao_confirmadamente_omitida","evidencias":"disponibilidade_usada_como_prova_sigilo"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--dimensao-confirmadamente-omitida-evidencia-nao-revisada--464eb23eb6b6
  Cenário: dimensao_confirmadamente_omitida / evidencia_nao_revisada
    Dado que os fatos documentados do recorte são {"dimensoes":"dimensao_confirmadamente_omitida","evidencias":"evidencia_nao_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--matriz-incompleta-evidencias-distintas-por-dimensao--a6592008b5be
  Cenário: matriz_incompleta / evidencias_distintas_por_dimensao
    Dado que os fatos documentados do recorte são {"dimensoes":"matriz_incompleta","evidencias":"evidencias_distintas_por_dimensao"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--matriz-incompleta-disponibilidade-usada-como-prova-sigil--f909347b0d0f
  Cenário: matriz_incompleta / disponibilidade_usada_como_prova_sigilo
    Dado que os fatos documentados do recorte são {"dimensoes":"matriz_incompleta","evidencias":"disponibilidade_usada_como_prova_sigilo"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--matriz-incompleta-evidencia-nao-revisada--912081e89786
  Cenário: matriz_incompleta / evidencia_nao_revisada
    Dado que os fatos documentados do recorte são {"dimensoes":"matriz_incompleta","evidencias":"evidencia_nao_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
