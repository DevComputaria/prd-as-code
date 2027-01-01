# language: pt
@requirement_REQ-RC16-R38 @rule_BR-RC16-R38 @rule_BR-RC16-art-7-par-4-base
Funcionalidade: Individualizar procedimentos segundo perfil da tomadora

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-004--cenario--oito-fatores-avaliados-ou-justificados-sem-mudanca-ou-re--633968615f90
  Cenário: oito_fatores_avaliados_ou_justificados / sem_mudanca_ou_revisao_registrada
    Dado que os fatos documentados do recorte são {"perfil":"oito_fatores_avaliados_ou_justificados","mudanca":"sem_mudanca_ou_revisao_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-004--cenario--oito-fatores-avaliados-ou-justificados-mudanca-conhecida--e561d29286b9
  Cenário: oito_fatores_avaliados_ou_justificados / mudanca_conhecida_sem_registro
    Dado que os fatos documentados do recorte são {"perfil":"oito_fatores_avaliados_ou_justificados","mudanca":"mudanca_conhecida_sem_registro"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-004--cenario--oito-fatores-avaliados-ou-justificados-mudanca-desconhec--cd4876e6a09f
  Cenário: oito_fatores_avaliados_ou_justificados / mudanca_desconhecida
    Dado que os fatos documentados do recorte são {"perfil":"oito_fatores_avaliados_ou_justificados","mudanca":"mudanca_desconhecida"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-004--cenario--fator-confirmadamente-omitido-sem-mudanca-ou-revisao-reg--97d35f56f712
  Cenário: fator_confirmadamente_omitido / sem_mudanca_ou_revisao_registrada
    Dado que os fatos documentados do recorte são {"perfil":"fator_confirmadamente_omitido","mudanca":"sem_mudanca_ou_revisao_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-004--cenario--fator-confirmadamente-omitido-mudanca-conhecida-sem-regi--3f635972dad0
  Cenário: fator_confirmadamente_omitido / mudanca_conhecida_sem_registro
    Dado que os fatos documentados do recorte são {"perfil":"fator_confirmadamente_omitido","mudanca":"mudanca_conhecida_sem_registro"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-004--cenario--fator-confirmadamente-omitido-mudanca-desconhecida--fbd95d732cf0
  Cenário: fator_confirmadamente_omitido / mudanca_desconhecida
    Dado que os fatos documentados do recorte são {"perfil":"fator_confirmadamente_omitido","mudanca":"mudanca_desconhecida"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-004--cenario--fatores-nao-verificados-sem-mudanca-ou-revisao-registrad--000588e877bf
  Cenário: fatores_nao_verificados / sem_mudanca_ou_revisao_registrada
    Dado que os fatos documentados do recorte são {"perfil":"fatores_nao_verificados","mudanca":"sem_mudanca_ou_revisao_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-004--cenario--fatores-nao-verificados-mudanca-conhecida-sem-registro--8f7581a828a6
  Cenário: fatores_nao_verificados / mudanca_conhecida_sem_registro
    Dado que os fatos documentados do recorte são {"perfil":"fatores_nao_verificados","mudanca":"mudanca_conhecida_sem_registro"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-004--cenario--fatores-nao-verificados-mudanca-desconhecida--77d04610c81f
  Cenário: fatores_nao_verificados / mudanca_desconhecida
    Dado que os fatos documentados do recorte são {"perfil":"fatores_nao_verificados","mudanca":"mudanca_desconhecida"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
