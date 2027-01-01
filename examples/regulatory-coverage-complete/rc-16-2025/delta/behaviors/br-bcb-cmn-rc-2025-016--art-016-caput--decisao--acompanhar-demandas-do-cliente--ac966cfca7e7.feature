# language: pt
@requirement_REQ-RC16-R65 @rule_BR-RC16-R65 @rule_BR-RC16-art-16-caput-base
Funcionalidade: Acompanhar demandas do cliente

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-016-caput--cenario--cliente-servico-andamento-e-resultado-quando-fechada-res--e391cae2dbcd
  Cenário: cliente_servico_andamento_e_resultado_quando_fechada / responsavel_prestadora_preservada
    Dado que os fatos documentados do recorte são {"demanda":"cliente_servico_andamento_e_resultado_quando_fechada","prestadora":"responsavel_prestadora_preservada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-016-caput--cenario--cliente-servico-andamento-e-resultado-quando-fechada-res--106b13d68774
  Cenário: cliente_servico_andamento_e_resultado_quando_fechada / responsabilidade_transferida
    Dado que os fatos documentados do recorte são {"demanda":"cliente_servico_andamento_e_resultado_quando_fechada","prestadora":"responsabilidade_transferida"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-016-caput--cenario--cliente-servico-andamento-e-resultado-quando-fechada-res--25e3e1124443
  Cenário: cliente_servico_andamento_e_resultado_quando_fechada / responsavel_nao_identificado
    Dado que os fatos documentados do recorte são {"demanda":"cliente_servico_andamento_e_resultado_quando_fechada","prestadora":"responsavel_nao_identificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-016-caput--cenario--fechada-sem-resultado-confirmado-responsavel-prestadora--f0c3f838f6c2
  Cenário: fechada_sem_resultado_confirmado / responsavel_prestadora_preservada
    Dado que os fatos documentados do recorte são {"demanda":"fechada_sem_resultado_confirmado","prestadora":"responsavel_prestadora_preservada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-016-caput--cenario--fechada-sem-resultado-confirmado-responsabilidade-transf--00090725285e
  Cenário: fechada_sem_resultado_confirmado / responsabilidade_transferida
    Dado que os fatos documentados do recorte são {"demanda":"fechada_sem_resultado_confirmado","prestadora":"responsabilidade_transferida"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-016-caput--cenario--fechada-sem-resultado-confirmado-responsavel-nao-identif--7bfd3f748aba
  Cenário: fechada_sem_resultado_confirmado / responsavel_nao_identificado
    Dado que os fatos documentados do recorte são {"demanda":"fechada_sem_resultado_confirmado","prestadora":"responsavel_nao_identificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-016-caput--cenario--historico-incompleto-responsavel-prestadora-preservada--2f773cef5694
  Cenário: historico_incompleto / responsavel_prestadora_preservada
    Dado que os fatos documentados do recorte são {"demanda":"historico_incompleto","prestadora":"responsavel_prestadora_preservada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-016-caput--cenario--historico-incompleto-responsabilidade-transferida--babf25b26162
  Cenário: historico_incompleto / responsabilidade_transferida
    Dado que os fatos documentados do recorte são {"demanda":"historico_incompleto","prestadora":"responsabilidade_transferida"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-016-caput--cenario--historico-incompleto-responsavel-nao-identificado--f8b4f2d31581
  Cenário: historico_incompleto / responsavel_nao_identificado
    Dado que os fatos documentados do recorte são {"demanda":"historico_incompleto","prestadora":"responsavel_nao_identificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
