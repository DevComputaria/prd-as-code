# language: pt
@requirement_REQ-RC16-R42 @rule_BR-RC16-R42 @rule_BR-RC16-art-8-par-2-inc-I-base @rule_BR-RC16-art-8-par-2-inc-II-base @rule_BR-RC16-art-8-par-2-inc-III-base @rule_BR-RC16-art-8-par-2-inc-III-al-a-base @rule_BR-RC16-art-8-par-2-inc-III-al-b-base @rule_BR-RC16-art-8-par-2-inc-III-al-c-base @rule_BR-RC16-art-8-par-2-inc-IV-base
Funcionalidade: Revisar papéis, esclarecimentos e compartilhamento

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--ambas-partes-dever-nao-atuacao-e-esclarecimento-responsa--16bbf8499ac5
  Cenário: ambas_partes_dever_nao_atuacao_e_esclarecimento / responsavel_e_escopo_capitulo_V
    Dado que os fatos documentados do recorte são {"deveres":"ambas_partes_dever_nao_atuacao_e_esclarecimento","compartilhamento":"responsavel_e_escopo_capitulo_V"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--ambas-partes-dever-nao-atuacao-e-esclarecimento-escopo-c--d12fbd0ddab3
  Cenário: ambas_partes_dever_nao_atuacao_e_esclarecimento / escopo_confirmadamente_incorreto
    Dado que os fatos documentados do recorte são {"deveres":"ambas_partes_dever_nao_atuacao_e_esclarecimento","compartilhamento":"escopo_confirmadamente_incorreto"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--ambas-partes-dever-nao-atuacao-e-esclarecimento-comparti--c9729a49355f
  Cenário: ambas_partes_dever_nao_atuacao_e_esclarecimento / compartilhamento_nao_documentado
    Dado que os fatos documentados do recorte são {"deveres":"ambas_partes_dever_nao_atuacao_e_esclarecimento","compartilhamento":"compartilhamento_nao_documentado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--dever-atribuido-parte-errada-responsavel-e-escopo-capitu--0f2cdf3dbb17
  Cenário: dever_atribuido_parte_errada / responsavel_e_escopo_capitulo_V
    Dado que os fatos documentados do recorte são {"deveres":"dever_atribuido_parte_errada","compartilhamento":"responsavel_e_escopo_capitulo_V"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--dever-atribuido-parte-errada-escopo-confirmadamente-inco--1e80cef53a3f
  Cenário: dever_atribuido_parte_errada / escopo_confirmadamente_incorreto
    Dado que os fatos documentados do recorte são {"deveres":"dever_atribuido_parte_errada","compartilhamento":"escopo_confirmadamente_incorreto"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--dever-atribuido-parte-errada-compartilhamento-nao-docume--8b99eb183284
  Cenário: dever_atribuido_parte_errada / compartilhamento_nao_documentado
    Dado que os fatos documentados do recorte são {"deveres":"dever_atribuido_parte_errada","compartilhamento":"compartilhamento_nao_documentado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--deveres-inconclusivos-responsavel-e-escopo-capitulo-v--b3347161604c
  Cenário: deveres_inconclusivos / responsavel_e_escopo_capitulo_V
    Dado que os fatos documentados do recorte são {"deveres":"deveres_inconclusivos","compartilhamento":"responsavel_e_escopo_capitulo_V"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--deveres-inconclusivos-escopo-confirmadamente-incorreto--0d1c019ccb3b
  Cenário: deveres_inconclusivos / escopo_confirmadamente_incorreto
    Dado que os fatos documentados do recorte são {"deveres":"deveres_inconclusivos","compartilhamento":"escopo_confirmadamente_incorreto"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--deveres-inconclusivos-compartilhamento-nao-documentado--1436f1a2eca0
  Cenário: deveres_inconclusivos / compartilhamento_nao_documentado
    Dado que os fatos documentados do recorte são {"deveres":"deveres_inconclusivos","compartilhamento":"compartilhamento_nao_documentado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
