# language: pt
@requirement_REQ-RC16-R29 @rule_BR-RC16-R29 @rule_BR-RC16-art-6-inc-V-base
Funcionalidade: Verificar exclusividade de contas pós-pagas

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-v--cenario--nenhum-conflito-documentado-tipo-e-vigencia-confirmados--5ba24e368b76
  Cenário: nenhum_conflito_documentado / tipo_e_vigencia_confirmados
    Dado que os fatos documentados do recorte são {"contratos_pos_paga":"nenhum_conflito_documentado","tipo_e_vigencia":"tipo_e_vigencia_confirmados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-v--cenario--nenhum-conflito-documentado-classificacao-ou-vigencia-in--6b71c7877ca0
  Cenário: nenhum_conflito_documentado / classificacao_ou_vigencia_incorreta
    Dado que os fatos documentados do recorte são {"contratos_pos_paga":"nenhum_conflito_documentado","tipo_e_vigencia":"classificacao_ou_vigencia_incorreta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-v--cenario--nenhum-conflito-documentado-tipo-ou-vigencia-desconhecid--3e1ade2ff569
  Cenário: nenhum_conflito_documentado / tipo_ou_vigencia_desconhecidos
    Dado que os fatos documentados do recorte são {"contratos_pos_paga":"nenhum_conflito_documentado","tipo_e_vigencia":"tipo_ou_vigencia_desconhecidos"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-v--cenario--conflito-confirmado-sem-excecao-tipo-e-vigencia-confirma--bb61f2331fda
  Cenário: conflito_confirmado_sem_excecao / tipo_e_vigencia_confirmados
    Dado que os fatos documentados do recorte são {"contratos_pos_paga":"conflito_confirmado_sem_excecao","tipo_e_vigencia":"tipo_e_vigencia_confirmados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-v--cenario--conflito-confirmado-sem-excecao-classificacao-ou-vigenci--e13e4b965480
  Cenário: conflito_confirmado_sem_excecao / classificacao_ou_vigencia_incorreta
    Dado que os fatos documentados do recorte são {"contratos_pos_paga":"conflito_confirmado_sem_excecao","tipo_e_vigencia":"classificacao_ou_vigencia_incorreta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-v--cenario--conflito-confirmado-sem-excecao-tipo-ou-vigencia-desconh--c0901acc5c05
  Cenário: conflito_confirmado_sem_excecao / tipo_ou_vigencia_desconhecidos
    Dado que os fatos documentados do recorte são {"contratos_pos_paga":"conflito_confirmado_sem_excecao","tipo_e_vigencia":"tipo_ou_vigencia_desconhecidos"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-v--cenario--consulta-incompleta-ou-excecao-invocada-tipo-e-vigencia--e3b6eaa89e27
  Cenário: consulta_incompleta_ou_excecao_invocada / tipo_e_vigencia_confirmados
    Dado que os fatos documentados do recorte são {"contratos_pos_paga":"consulta_incompleta_ou_excecao_invocada","tipo_e_vigencia":"tipo_e_vigencia_confirmados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-v--cenario--consulta-incompleta-ou-excecao-invocada-classificacao-ou--0ce45d5644a2
  Cenário: consulta_incompleta_ou_excecao_invocada / classificacao_ou_vigencia_incorreta
    Dado que os fatos documentados do recorte são {"contratos_pos_paga":"consulta_incompleta_ou_excecao_invocada","tipo_e_vigencia":"classificacao_ou_vigencia_incorreta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-v--cenario--consulta-incompleta-ou-excecao-invocada-tipo-ou-vigencia--192c175f7754
  Cenário: consulta_incompleta_ou_excecao_invocada / tipo_ou_vigencia_desconhecidos
    Dado que os fatos documentados do recorte são {"contratos_pos_paga":"consulta_incompleta_ou_excecao_invocada","tipo_e_vigencia":"tipo_ou_vigencia_desconhecidos"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
