# language: pt
@requirement_REQ-RC16-R27 @rule_BR-RC16-R27 @rule_BR-RC16-art-6-inc-III-base
Funcionalidade: Verificar exclusividade de contas de poupança

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-iii--cenario--nenhum-conflito-documentado-tipo-e-vigencia-confirmados--5e3cfa314ca1
  Cenário: nenhum_conflito_documentado / tipo_e_vigencia_confirmados
    Dado que os fatos documentados do recorte são {"contratos_poupanca":"nenhum_conflito_documentado","tipo_e_vigencia":"tipo_e_vigencia_confirmados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-iii--cenario--nenhum-conflito-documentado-classificacao-ou-vigencia-in--33599022b2dd
  Cenário: nenhum_conflito_documentado / classificacao_ou_vigencia_incorreta
    Dado que os fatos documentados do recorte são {"contratos_poupanca":"nenhum_conflito_documentado","tipo_e_vigencia":"classificacao_ou_vigencia_incorreta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-iii--cenario--nenhum-conflito-documentado-tipo-ou-vigencia-desconhecid--3c283e95f5ed
  Cenário: nenhum_conflito_documentado / tipo_ou_vigencia_desconhecidos
    Dado que os fatos documentados do recorte são {"contratos_poupanca":"nenhum_conflito_documentado","tipo_e_vigencia":"tipo_ou_vigencia_desconhecidos"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-iii--cenario--conflito-confirmado-sem-excecao-tipo-e-vigencia-confirma--bb4a19ab064f
  Cenário: conflito_confirmado_sem_excecao / tipo_e_vigencia_confirmados
    Dado que os fatos documentados do recorte são {"contratos_poupanca":"conflito_confirmado_sem_excecao","tipo_e_vigencia":"tipo_e_vigencia_confirmados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-iii--cenario--conflito-confirmado-sem-excecao-classificacao-ou-vigenci--c2fa20b103b8
  Cenário: conflito_confirmado_sem_excecao / classificacao_ou_vigencia_incorreta
    Dado que os fatos documentados do recorte são {"contratos_poupanca":"conflito_confirmado_sem_excecao","tipo_e_vigencia":"classificacao_ou_vigencia_incorreta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-iii--cenario--conflito-confirmado-sem-excecao-tipo-ou-vigencia-desconh--b65e8c787330
  Cenário: conflito_confirmado_sem_excecao / tipo_ou_vigencia_desconhecidos
    Dado que os fatos documentados do recorte são {"contratos_poupanca":"conflito_confirmado_sem_excecao","tipo_e_vigencia":"tipo_ou_vigencia_desconhecidos"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-iii--cenario--consulta-incompleta-ou-excecao-invocada-tipo-e-vigencia--be571455dd1c
  Cenário: consulta_incompleta_ou_excecao_invocada / tipo_e_vigencia_confirmados
    Dado que os fatos documentados do recorte são {"contratos_poupanca":"consulta_incompleta_ou_excecao_invocada","tipo_e_vigencia":"tipo_e_vigencia_confirmados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-iii--cenario--consulta-incompleta-ou-excecao-invocada-classificacao-ou--d886dac8eee6
  Cenário: consulta_incompleta_ou_excecao_invocada / classificacao_ou_vigencia_incorreta
    Dado que os fatos documentados do recorte são {"contratos_poupanca":"consulta_incompleta_ou_excecao_invocada","tipo_e_vigencia":"classificacao_ou_vigencia_incorreta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-iii--cenario--consulta-incompleta-ou-excecao-invocada-tipo-ou-vigencia--f57d8109e5e3
  Cenário: consulta_incompleta_ou_excecao_invocada / tipo_ou_vigencia_desconhecidos
    Dado que os fatos documentados do recorte são {"contratos_poupanca":"consulta_incompleta_ou_excecao_invocada","tipo_e_vigencia":"tipo_ou_vigencia_desconhecidos"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
