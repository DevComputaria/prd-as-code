# language: pt
@requirement_REQ-RC16-R63 @rule_BR-RC16-R63 @rule_BR-RC16-art-15-caput-base
Funcionalidade: Confrontar tarifas permitidas

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-015-caput--cenario--tarifa-e-servico-identificados-versao-normativa-e-fundam--48cb3bb76217
  Cenário: tarifa_e_servico_identificados / versao_normativa_e_fundamento_registrados
    Dado que os fatos documentados do recorte são {"tarifa":"tarifa_e_servico_identificados","fundamento":"versao_normativa_e_fundamento_registrados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-015-caput--cenario--tarifa-e-servico-identificados-incompatibilidade-normati--6cf972bdefe9
  Cenário: tarifa_e_servico_identificados / incompatibilidade_normativa_documentada
    Dado que os fatos documentados do recorte são {"tarifa":"tarifa_e_servico_identificados","fundamento":"incompatibilidade_normativa_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-015-caput--cenario--tarifa-e-servico-identificados-previsao-nao-confirmada--1a0d5cf13138
  Cenário: tarifa_e_servico_identificados / previsao_nao_confirmada
    Dado que os fatos documentados do recorte são {"tarifa":"tarifa_e_servico_identificados","fundamento":"previsao_nao_confirmada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-015-caput--cenario--tarifa-associada-servico-errado-versao-normativa-e-funda--7ce544ec18bd
  Cenário: tarifa_associada_servico_errado / versao_normativa_e_fundamento_registrados
    Dado que os fatos documentados do recorte são {"tarifa":"tarifa_associada_servico_errado","fundamento":"versao_normativa_e_fundamento_registrados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-015-caput--cenario--tarifa-associada-servico-errado-incompatibilidade-normat--ab2df436dbf8
  Cenário: tarifa_associada_servico_errado / incompatibilidade_normativa_documentada
    Dado que os fatos documentados do recorte são {"tarifa":"tarifa_associada_servico_errado","fundamento":"incompatibilidade_normativa_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-015-caput--cenario--tarifa-associada-servico-errado-previsao-nao-confirmada--1b3e7e19dbb9
  Cenário: tarifa_associada_servico_errado / previsao_nao_confirmada
    Dado que os fatos documentados do recorte são {"tarifa":"tarifa_associada_servico_errado","fundamento":"previsao_nao_confirmada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-015-caput--cenario--tarifa-nao-identificada-versao-normativa-e-fundamento-re--372ad3af31e7
  Cenário: tarifa_nao_identificada / versao_normativa_e_fundamento_registrados
    Dado que os fatos documentados do recorte são {"tarifa":"tarifa_nao_identificada","fundamento":"versao_normativa_e_fundamento_registrados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-015-caput--cenario--tarifa-nao-identificada-incompatibilidade-normativa-docu--db498fecb66f
  Cenário: tarifa_nao_identificada / incompatibilidade_normativa_documentada
    Dado que os fatos documentados do recorte são {"tarifa":"tarifa_nao_identificada","fundamento":"incompatibilidade_normativa_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-015-caput--cenario--tarifa-nao-identificada-previsao-nao-confirmada--8a15f61ac12d
  Cenário: tarifa_nao_identificada / previsao_nao_confirmada
    Dado que os fatos documentados do recorte são {"tarifa":"tarifa_nao_identificada","fundamento":"previsao_nao_confirmada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
