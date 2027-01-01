# language: pt
@requirement_REQ-RC16-R25 @rule_BR-RC16-R25 @rule_BR-RC16-art-6-inc-I-base
Funcionalidade: Revisar finalidade de correspondente

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-i--cenario--objeto-baas-sem-finalidade-correspondente-documentado-tr--a5fa6cb4dd09
  Cenário: objeto_baas_sem_finalidade_correspondente_documentado / trecho_contratual_localizado
    Dado que os fatos documentados do recorte são {"objeto":"objeto_baas_sem_finalidade_correspondente_documentado","evidencia":"trecho_contratual_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-i--cenario--objeto-baas-sem-finalidade-correspondente-documentado-tr--743d3dfe4fd8
  Cenário: objeto_baas_sem_finalidade_correspondente_documentado / trecho_contradiz_finalidade_declarada
    Dado que os fatos documentados do recorte são {"objeto":"objeto_baas_sem_finalidade_correspondente_documentado","evidencia":"trecho_contradiz_finalidade_declarada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-i--cenario--objeto-baas-sem-finalidade-correspondente-documentado-tr--2295cbec2677
  Cenário: objeto_baas_sem_finalidade_correspondente_documentado / trecho_ausente
    Dado que os fatos documentados do recorte são {"objeto":"objeto_baas_sem_finalidade_correspondente_documentado","evidencia":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-i--cenario--finalidade-correspondente-identificada-trecho-contratual--1feee767f9f3
  Cenário: finalidade_correspondente_identificada / trecho_contratual_localizado
    Dado que os fatos documentados do recorte são {"objeto":"finalidade_correspondente_identificada","evidencia":"trecho_contratual_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-i--cenario--finalidade-correspondente-identificada-trecho-contradiz--0736cdaf829b
  Cenário: finalidade_correspondente_identificada / trecho_contradiz_finalidade_declarada
    Dado que os fatos documentados do recorte são {"objeto":"finalidade_correspondente_identificada","evidencia":"trecho_contradiz_finalidade_declarada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-i--cenario--finalidade-correspondente-identificada-trecho-ausente--41a5962b98dd
  Cenário: finalidade_correspondente_identificada / trecho_ausente
    Dado que os fatos documentados do recorte são {"objeto":"finalidade_correspondente_identificada","evidencia":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-i--cenario--objeto-hibrido-ou-incerto-trecho-contratual-localizado--cbd520d58e60
  Cenário: objeto_hibrido_ou_incerto / trecho_contratual_localizado
    Dado que os fatos documentados do recorte são {"objeto":"objeto_hibrido_ou_incerto","evidencia":"trecho_contratual_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-i--cenario--objeto-hibrido-ou-incerto-trecho-contradiz-finalidade-de--278ea6bc6629
  Cenário: objeto_hibrido_ou_incerto / trecho_contradiz_finalidade_declarada
    Dado que os fatos documentados do recorte são {"objeto":"objeto_hibrido_ou_incerto","evidencia":"trecho_contradiz_finalidade_declarada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-i--cenario--objeto-hibrido-ou-incerto-trecho-ausente--a362a5d38f63
  Cenário: objeto_hibrido_ou_incerto / trecho_ausente
    Dado que os fatos documentados do recorte são {"objeto":"objeto_hibrido_ou_incerto","evidencia":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
