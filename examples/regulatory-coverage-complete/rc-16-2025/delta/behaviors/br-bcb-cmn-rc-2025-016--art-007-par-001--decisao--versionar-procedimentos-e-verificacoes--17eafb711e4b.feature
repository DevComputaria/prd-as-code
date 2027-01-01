# language: pt
@requirement_REQ-RC16-R35 @rule_BR-RC16-R35 @rule_BR-RC16-art-7-par-1-base
Funcionalidade: Versionar procedimentos e verificações

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-001--cenario--data-responsavel-versao-e-evidencia-versoes-anteriores-c--29dfbb12ea20
  Cenário: data_responsavel_versao_e_evidencia / versoes_anteriores_consultaveis
    Dado que os fatos documentados do recorte são {"revisao":"data_responsavel_versao_e_evidencia","historico":"versoes_anteriores_consultaveis"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-001--cenario--data-responsavel-versao-e-evidencia-versao-anterior-perd--bdb99711c1b0
  Cenário: data_responsavel_versao_e_evidencia / versao_anterior_perdida
    Dado que os fatos documentados do recorte são {"revisao":"data_responsavel_versao_e_evidencia","historico":"versao_anterior_perdida"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-001--cenario--data-responsavel-versao-e-evidencia-historico-nao-verifi--82dff32ca8af
  Cenário: data_responsavel_versao_e_evidencia / historico_nao_verificado
    Dado que os fatos documentados do recorte são {"revisao":"data_responsavel_versao_e_evidencia","historico":"historico_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-001--cenario--versao-anterior-referenciada-errada-versoes-anteriores-c--afd3c5ce81c6
  Cenário: versao_anterior_referenciada_errada / versoes_anteriores_consultaveis
    Dado que os fatos documentados do recorte são {"revisao":"versao_anterior_referenciada_errada","historico":"versoes_anteriores_consultaveis"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-001--cenario--versao-anterior-referenciada-errada-versao-anterior-perd--d305c64f1437
  Cenário: versao_anterior_referenciada_errada / versao_anterior_perdida
    Dado que os fatos documentados do recorte são {"revisao":"versao_anterior_referenciada_errada","historico":"versao_anterior_perdida"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-001--cenario--versao-anterior-referenciada-errada-historico-nao-verifi--d8d8c883e17e
  Cenário: versao_anterior_referenciada_errada / historico_nao_verificado
    Dado que os fatos documentados do recorte são {"revisao":"versao_anterior_referenciada_errada","historico":"historico_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-001--cenario--metadados-incompletos-versoes-anteriores-consultaveis--dc882ade8022
  Cenário: metadados_incompletos / versoes_anteriores_consultaveis
    Dado que os fatos documentados do recorte são {"revisao":"metadados_incompletos","historico":"versoes_anteriores_consultaveis"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-001--cenario--metadados-incompletos-versao-anterior-perdida--b004f383ce57
  Cenário: metadados_incompletos / versao_anterior_perdida
    Dado que os fatos documentados do recorte são {"revisao":"metadados_incompletos","historico":"versao_anterior_perdida"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-001--cenario--metadados-incompletos-historico-nao-verificado--e5ba91a14781
  Cenário: metadados_incompletos / historico_nao_verificado
    Dado que os fatos documentados do recorte são {"revisao":"metadados_incompletos","historico":"historico_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
