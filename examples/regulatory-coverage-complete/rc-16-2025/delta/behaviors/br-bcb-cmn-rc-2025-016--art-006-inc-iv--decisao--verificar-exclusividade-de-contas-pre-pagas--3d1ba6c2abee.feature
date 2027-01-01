# language: pt
@requirement_REQ-RC16-R28 @rule_BR-RC16-R28 @rule_BR-RC16-art-6-inc-IV-base
Funcionalidade: Verificar exclusividade de contas pré-pagas

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-iv--cenario--nenhum-conflito-documentado-tipo-e-vigencia-confirmados--44e47d017d38
  Cenário: nenhum_conflito_documentado / tipo_e_vigencia_confirmados
    Dado que os fatos documentados do recorte são {"contratos_pre_paga":"nenhum_conflito_documentado","tipo_e_vigencia":"tipo_e_vigencia_confirmados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-iv--cenario--nenhum-conflito-documentado-classificacao-ou-vigencia-in--b568f75c0fb8
  Cenário: nenhum_conflito_documentado / classificacao_ou_vigencia_incorreta
    Dado que os fatos documentados do recorte são {"contratos_pre_paga":"nenhum_conflito_documentado","tipo_e_vigencia":"classificacao_ou_vigencia_incorreta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-iv--cenario--nenhum-conflito-documentado-tipo-ou-vigencia-desconhecid--e19ec3aabb64
  Cenário: nenhum_conflito_documentado / tipo_ou_vigencia_desconhecidos
    Dado que os fatos documentados do recorte são {"contratos_pre_paga":"nenhum_conflito_documentado","tipo_e_vigencia":"tipo_ou_vigencia_desconhecidos"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-iv--cenario--conflito-confirmado-sem-excecao-tipo-e-vigencia-confirma--05953316fad8
  Cenário: conflito_confirmado_sem_excecao / tipo_e_vigencia_confirmados
    Dado que os fatos documentados do recorte são {"contratos_pre_paga":"conflito_confirmado_sem_excecao","tipo_e_vigencia":"tipo_e_vigencia_confirmados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-iv--cenario--conflito-confirmado-sem-excecao-classificacao-ou-vigenci--c53cd1242e84
  Cenário: conflito_confirmado_sem_excecao / classificacao_ou_vigencia_incorreta
    Dado que os fatos documentados do recorte são {"contratos_pre_paga":"conflito_confirmado_sem_excecao","tipo_e_vigencia":"classificacao_ou_vigencia_incorreta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-iv--cenario--conflito-confirmado-sem-excecao-tipo-ou-vigencia-desconh--0e492db38489
  Cenário: conflito_confirmado_sem_excecao / tipo_ou_vigencia_desconhecidos
    Dado que os fatos documentados do recorte são {"contratos_pre_paga":"conflito_confirmado_sem_excecao","tipo_e_vigencia":"tipo_ou_vigencia_desconhecidos"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-iv--cenario--consulta-incompleta-ou-excecao-invocada-tipo-e-vigencia--2460057b11c4
  Cenário: consulta_incompleta_ou_excecao_invocada / tipo_e_vigencia_confirmados
    Dado que os fatos documentados do recorte são {"contratos_pre_paga":"consulta_incompleta_ou_excecao_invocada","tipo_e_vigencia":"tipo_e_vigencia_confirmados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-iv--cenario--consulta-incompleta-ou-excecao-invocada-classificacao-ou--bd83d25e6d4c
  Cenário: consulta_incompleta_ou_excecao_invocada / classificacao_ou_vigencia_incorreta
    Dado que os fatos documentados do recorte são {"contratos_pre_paga":"consulta_incompleta_ou_excecao_invocada","tipo_e_vigencia":"classificacao_ou_vigencia_incorreta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-iv--cenario--consulta-incompleta-ou-excecao-invocada-tipo-ou-vigencia--9a4ac9cb2796
  Cenário: consulta_incompleta_ou_excecao_invocada / tipo_ou_vigencia_desconhecidos
    Dado que os fatos documentados do recorte são {"contratos_pre_paga":"consulta_incompleta_ou_excecao_invocada","tipo_e_vigencia":"tipo_ou_vigencia_desconhecidos"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
