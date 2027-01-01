# language: pt
@requirement_REQ-RC16-R43 @rule_BR-RC16-R43 @rule_BR-RC16-art-8-par-2-inc-V-base @rule_BR-RC16-art-8-par-2-inc-V-al-a-base @rule_BR-RC16-art-8-par-2-inc-V-al-b-base
Funcionalidade: Registrar insumos KYC e comunicação de tarifas

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--categorias-kyc-risco-fraude-pld-vinculadas-prestadora-ev--d615b278b091
  Cenário: categorias_kyc_risco_fraude_pld_vinculadas_prestadora / evidencia_comunicacao_localizada
    Dado que os fatos documentados do recorte são {"dados":"categorias_kyc_risco_fraude_pld_vinculadas_prestadora","tarifa":"evidencia_comunicacao_localizada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--categorias-kyc-risco-fraude-pld-vinculadas-prestadora-fa--a6424500d1ac
  Cenário: categorias_kyc_risco_fraude_pld_vinculadas_prestadora / falha_clareza_registrada
    Dado que os fatos documentados do recorte são {"dados":"categorias_kyc_risco_fraude_pld_vinculadas_prestadora","tarifa":"falha_clareza_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--categorias-kyc-risco-fraude-pld-vinculadas-prestadora-co--75b931197b4a
  Cenário: categorias_kyc_risco_fraude_pld_vinculadas_prestadora / comunicacao_nao_documentada
    Dado que os fatos documentados do recorte são {"dados":"categorias_kyc_risco_fraude_pld_vinculadas_prestadora","tarifa":"comunicacao_nao_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--responsavel-errado-evidencia-comunicacao-localizada--0786d777367a
  Cenário: responsavel_errado / evidencia_comunicacao_localizada
    Dado que os fatos documentados do recorte são {"dados":"responsavel_errado","tarifa":"evidencia_comunicacao_localizada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--responsavel-errado-falha-clareza-registrada--4aae3d6a81ae
  Cenário: responsavel_errado / falha_clareza_registrada
    Dado que os fatos documentados do recorte são {"dados":"responsavel_errado","tarifa":"falha_clareza_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--responsavel-errado-comunicacao-nao-documentada--7a62c1892c45
  Cenário: responsavel_errado / comunicacao_nao_documentada
    Dado que os fatos documentados do recorte são {"dados":"responsavel_errado","tarifa":"comunicacao_nao_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--categorias-nao-mapeadas-evidencia-comunicacao-localizada--05a38c7975f6
  Cenário: categorias_nao_mapeadas / evidencia_comunicacao_localizada
    Dado que os fatos documentados do recorte são {"dados":"categorias_nao_mapeadas","tarifa":"evidencia_comunicacao_localizada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--categorias-nao-mapeadas-falha-clareza-registrada--ed8571963711
  Cenário: categorias_nao_mapeadas / falha_clareza_registrada
    Dado que os fatos documentados do recorte são {"dados":"categorias_nao_mapeadas","tarifa":"falha_clareza_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--categorias-nao-mapeadas-comunicacao-nao-documentada--38807844893c
  Cenário: categorias_nao_mapeadas / comunicacao_nao_documentada
    Dado que os fatos documentados do recorte são {"dados":"categorias_nao_mapeadas","tarifa":"comunicacao_nao_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
