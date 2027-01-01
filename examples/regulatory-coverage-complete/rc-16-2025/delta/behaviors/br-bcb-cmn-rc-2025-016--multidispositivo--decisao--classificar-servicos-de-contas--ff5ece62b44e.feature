# language: pt
@requirement_REQ-RC16-R09 @rule_BR-RC16-R09
Funcionalidade: Classificar serviços de contas

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--modalidade-prevista-abertura-manutencao-ou-encerramento--21b0cd004cba
  Cenário: modalidade_prevista / abertura_manutencao_ou_encerramento
    Dado que os fatos documentados do recorte são {"tipo_conta":"modalidade_prevista","servico":"abertura_manutencao_ou_encerramento"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--modalidade-prevista-servico-distinto-confirmado--e4640481995b
  Cenário: modalidade_prevista / servico_distinto_confirmado
    Dado que os fatos documentados do recorte são {"tipo_conta":"modalidade_prevista","servico":"servico_distinto_confirmado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--modalidade-prevista-servico-nao-informado--c0d177b59d28
  Cenário: modalidade_prevista / servico_nao_informado
    Dado que os fatos documentados do recorte são {"tipo_conta":"modalidade_prevista","servico":"servico_nao_informado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--tipo-incompativel-confirmado-abertura-manutencao-ou-ence--6ecef66ccff0
  Cenário: tipo_incompativel_confirmado / abertura_manutencao_ou_encerramento
    Dado que os fatos documentados do recorte são {"tipo_conta":"tipo_incompativel_confirmado","servico":"abertura_manutencao_ou_encerramento"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--tipo-incompativel-confirmado-servico-distinto-confirmado--0de42a68369a
  Cenário: tipo_incompativel_confirmado / servico_distinto_confirmado
    Dado que os fatos documentados do recorte são {"tipo_conta":"tipo_incompativel_confirmado","servico":"servico_distinto_confirmado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--tipo-incompativel-confirmado-servico-nao-informado--63436c250c33
  Cenário: tipo_incompativel_confirmado / servico_nao_informado
    Dado que os fatos documentados do recorte são {"tipo_conta":"tipo_incompativel_confirmado","servico":"servico_nao_informado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--tipo-nao-classificado-abertura-manutencao-ou-encerrament--200c7e04147c
  Cenário: tipo_nao_classificado / abertura_manutencao_ou_encerramento
    Dado que os fatos documentados do recorte são {"tipo_conta":"tipo_nao_classificado","servico":"abertura_manutencao_ou_encerramento"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--tipo-nao-classificado-servico-distinto-confirmado--56afdfa74915
  Cenário: tipo_nao_classificado / servico_distinto_confirmado
    Dado que os fatos documentados do recorte são {"tipo_conta":"tipo_nao_classificado","servico":"servico_distinto_confirmado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--tipo-nao-classificado-servico-nao-informado--263c16eb80db
  Cenário: tipo_nao_classificado / servico_nao_informado
    Dado que os fatos documentados do recorte são {"tipo_conta":"tipo_nao_classificado","servico":"servico_nao_informado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
