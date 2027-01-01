# language: pt
@requirement_REQ-RC16-R56 @rule_BR-RC16-R56 @rule_BR-RC16-art-12-caput-base
Funcionalidade: Mapear requisitos de crédito

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-012-caput--cenario--fonte-por-servico-registrada-controle-interno-e-risco-vi--b2a8373016ef
  Cenário: fonte_por_servico_registrada / controle_interno_e_risco_vinculados
    Dado que os fatos documentados do recorte são {"norma_credito":"fonte_por_servico_registrada","controle":"controle_interno_e_risco_vinculados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-012-caput--cenario--fonte-por-servico-registrada-controle-dispensado-por-baa--f0655d996b4b
  Cenário: fonte_por_servico_registrada / controle_dispensado_por_baas
    Dado que os fatos documentados do recorte são {"norma_credito":"fonte_por_servico_registrada","controle":"controle_dispensado_por_baas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-012-caput--cenario--fonte-por-servico-registrada-controle-nao-identificado--814657406527
  Cenário: fonte_por_servico_registrada / controle_nao_identificado
    Dado que os fatos documentados do recorte são {"norma_credito":"fonte_por_servico_registrada","controle":"controle_nao_identificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-012-caput--cenario--fonte-inaplicavel-confirmada-controle-interno-e-risco-vi--8a3aba7b77bb
  Cenário: fonte_inaplicavel_confirmada / controle_interno_e_risco_vinculados
    Dado que os fatos documentados do recorte são {"norma_credito":"fonte_inaplicavel_confirmada","controle":"controle_interno_e_risco_vinculados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-012-caput--cenario--fonte-inaplicavel-confirmada-controle-dispensado-por-baa--513cfa206a91
  Cenário: fonte_inaplicavel_confirmada / controle_dispensado_por_baas
    Dado que os fatos documentados do recorte são {"norma_credito":"fonte_inaplicavel_confirmada","controle":"controle_dispensado_por_baas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-012-caput--cenario--fonte-inaplicavel-confirmada-controle-nao-identificado--29ed65921d78
  Cenário: fonte_inaplicavel_confirmada / controle_nao_identificado
    Dado que os fatos documentados do recorte são {"norma_credito":"fonte_inaplicavel_confirmada","controle":"controle_nao_identificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-012-caput--cenario--norma-nao-verificada-controle-interno-e-risco-vinculados--a74561de00bb
  Cenário: norma_nao_verificada / controle_interno_e_risco_vinculados
    Dado que os fatos documentados do recorte são {"norma_credito":"norma_nao_verificada","controle":"controle_interno_e_risco_vinculados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-012-caput--cenario--norma-nao-verificada-controle-dispensado-por-baas--5da7a586eca3
  Cenário: norma_nao_verificada / controle_dispensado_por_baas
    Dado que os fatos documentados do recorte são {"norma_credito":"norma_nao_verificada","controle":"controle_dispensado_por_baas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-012-caput--cenario--norma-nao-verificada-controle-nao-identificado--467f5fe7dd8f
  Cenário: norma_nao_verificada / controle_nao_identificado
    Dado que os fatos documentados do recorte são {"norma_credito":"norma_nao_verificada","controle":"controle_nao_identificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
