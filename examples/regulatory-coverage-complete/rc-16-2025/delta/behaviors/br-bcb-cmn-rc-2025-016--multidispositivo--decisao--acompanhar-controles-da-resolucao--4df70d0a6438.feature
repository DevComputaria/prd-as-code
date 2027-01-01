# language: pt
@requirement_REQ-RC16-R67 @rule_BR-RC16-R67 @rule_BR-RC16-art-17-caput-base @rule_BR-RC16-art-17-inc-I-base @rule_BR-RC16-art-17-inc-II-base @rule_BR-RC16-art-17-inc-III-base @rule_BR-RC16-art-17-inc-III-detect @rule_BR-RC16-art-17-inc-III-correct
Funcionalidade: Acompanhar controles da resolução

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--responsavel-controle-evidencia-estado-sem-deficiencia-ou--9460bc62fc23
  Cenário: responsavel_controle_evidencia_estado / sem_deficiencia_ou_acao_historico_registrados
    Dado que os fatos documentados do recorte são {"mecanismo":"responsavel_controle_evidencia_estado","deficiencia":"sem_deficiencia_ou_acao_historico_registrados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--responsavel-controle-evidencia-estado-deficiencia-confir--7406960474cd
  Cenário: responsavel_controle_evidencia_estado / deficiencia_confirmada_sem_acao
    Dado que os fatos documentados do recorte são {"mecanismo":"responsavel_controle_evidencia_estado","deficiencia":"deficiencia_confirmada_sem_acao"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--responsavel-controle-evidencia-estado-tratamento-nao-ver--28a97140d9ac
  Cenário: responsavel_controle_evidencia_estado / tratamento_nao_verificado
    Dado que os fatos documentados do recorte são {"mecanismo":"responsavel_controle_evidencia_estado","deficiencia":"tratamento_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--teste-marcado-executado-sem-resultado-confirmado-sem-def--9fd444eaa66b
  Cenário: teste_marcado_executado_sem_resultado_confirmado / sem_deficiencia_ou_acao_historico_registrados
    Dado que os fatos documentados do recorte são {"mecanismo":"teste_marcado_executado_sem_resultado_confirmado","deficiencia":"sem_deficiencia_ou_acao_historico_registrados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--teste-marcado-executado-sem-resultado-confirmado-deficie--c7eda8f27cd2
  Cenário: teste_marcado_executado_sem_resultado_confirmado / deficiencia_confirmada_sem_acao
    Dado que os fatos documentados do recorte são {"mecanismo":"teste_marcado_executado_sem_resultado_confirmado","deficiencia":"deficiencia_confirmada_sem_acao"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--teste-marcado-executado-sem-resultado-confirmado-tratame--d650d1ce65e8
  Cenário: teste_marcado_executado_sem_resultado_confirmado / tratamento_nao_verificado
    Dado que os fatos documentados do recorte são {"mecanismo":"teste_marcado_executado_sem_resultado_confirmado","deficiencia":"tratamento_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--evidencia-nao-disponivel-sem-deficiencia-ou-acao-histori--c97d71ba9af2
  Cenário: evidencia_nao_disponivel / sem_deficiencia_ou_acao_historico_registrados
    Dado que os fatos documentados do recorte são {"mecanismo":"evidencia_nao_disponivel","deficiencia":"sem_deficiencia_ou_acao_historico_registrados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--evidencia-nao-disponivel-deficiencia-confirmada-sem-acao--5f8fd652396c
  Cenário: evidencia_nao_disponivel / deficiencia_confirmada_sem_acao
    Dado que os fatos documentados do recorte são {"mecanismo":"evidencia_nao_disponivel","deficiencia":"deficiencia_confirmada_sem_acao"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--evidencia-nao-disponivel-tratamento-nao-verificado--77f74b6328fb
  Cenário: evidencia_nao_disponivel / tratamento_nao_verificado
    Dado que os fatos documentados do recorte são {"mecanismo":"evidencia_nao_disponivel","deficiencia":"tratamento_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
