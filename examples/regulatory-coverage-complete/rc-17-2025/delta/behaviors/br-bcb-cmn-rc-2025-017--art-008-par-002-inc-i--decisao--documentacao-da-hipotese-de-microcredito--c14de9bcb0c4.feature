# language: pt
@requirement_REQ-RC17-R20 @rule_BR-RC17-R20
Funcionalidade: Documentação da hipótese de microcrédito

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-008-par-002-inc-i--cenario--justificativa-e-referencias-disponiveis--e194fae741da
  Cenário: Justificativa e referências disponíveis
    Dado que os fatos documentados do recorte são {"identificacaoExcecao":"ENTIDADE_CONTRATO_E_FUNDAMENTO_REFERENCIADOS","evidenciaEnquadramento":"JUSTIFICATIVA_E_EVIDENCIAS_REFERENCIADAS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-008-par-002-inc-i--cenario--evidencia-externa-contradiz-declaracao--ef21eff752b8
  Cenário: Evidência externa contradiz declaração
    Dado que os fatos documentados do recorte são {"identificacaoExcecao":"ENTIDADE_CONTRATO_E_FUNDAMENTO_REFERENCIADOS","evidenciaEnquadramento":"EVIDENCIA_DOCUMENTADA_CONTRADIZ_JUSTIFICATIVA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-008-par-002-inc-i--cenario--so-autodeclaracao--b2a6931ab7a7
  Cenário: Só autodeclaração
    Dado que os fatos documentados do recorte são {"identificacaoExcecao":"ENTIDADE_CONTRATO_E_FUNDAMENTO_REFERENCIADOS","evidenciaEnquadramento":"SOMENTE_AUTODECLARACAO_OU_JUSTIFICATIVA_AUSENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-008-par-002-inc-i--cenario--fundamento-legal-ausente--712bb213935a
  Cenário: Fundamento legal ausente
    Dado que os fatos documentados do recorte são {"identificacaoExcecao":"FUNDAMENTO_LEGAL_AUSENTE","evidenciaEnquadramento":"JUSTIFICATIVA_E_EVIDENCIAS_REFERENCIADAS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-008-par-002-inc-i--cenario--entidade-nao-identificada--f98d603471c9
  Cenário: Entidade não identificada
    Dado que os fatos documentados do recorte são {"identificacaoExcecao":"ENTIDADE_OU_CONTRATO_INDETERMINADO","evidenciaEnquadramento":"EVIDENCIA_DOCUMENTADA_CONTRADIZ_JUSTIFICATIVA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
