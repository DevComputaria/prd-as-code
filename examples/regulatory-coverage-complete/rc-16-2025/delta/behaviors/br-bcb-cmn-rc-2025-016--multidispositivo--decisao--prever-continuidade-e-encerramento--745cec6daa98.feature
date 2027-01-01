# language: pt
@requirement_REQ-RC16-R48 @rule_BR-RC16-R48 @rule_BR-RC16-art-8-par-6-inc-II-al-a-base @rule_BR-RC16-art-8-par-6-inc-II-al-b-base @rule_BR-RC16-art-8-par-6-inc-II-al-c-base
Funcionalidade: Prever continuidade e encerramento

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--continuidade-impacto-comunicacao-documentados-opcao-regi--f318b54d3834
  Cenário: continuidade_impacto_comunicacao_documentados / opcao_registrada_quando_aplicavel
    Dado que os fatos documentados do recorte são {"alternativa":"continuidade_impacto_comunicacao_documentados","opcao_cliente":"opcao_registrada_quando_aplicavel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--continuidade-impacto-comunicacao-documentados-decisao-cl--4149abd7f57a
  Cenário: continuidade_impacto_comunicacao_documentados / decisao_cliente_presumida
    Dado que os fatos documentados do recorte são {"alternativa":"continuidade_impacto_comunicacao_documentados","opcao_cliente":"decisao_cliente_presumida"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--continuidade-impacto-comunicacao-documentados-aplicabili--4729a249f3cf
  Cenário: continuidade_impacto_comunicacao_documentados / aplicabilidade_ou_opcao_incerta
    Dado que os fatos documentados do recorte são {"alternativa":"continuidade_impacto_comunicacao_documentados","opcao_cliente":"aplicabilidade_ou_opcao_incerta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--continuidade-presumida-contraria-registro-opcao-registra--f8f83adfef62
  Cenário: continuidade_presumida_contraria_registro / opcao_registrada_quando_aplicavel
    Dado que os fatos documentados do recorte são {"alternativa":"continuidade_presumida_contraria_registro","opcao_cliente":"opcao_registrada_quando_aplicavel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--continuidade-presumida-contraria-registro-decisao-client--c462a705534d
  Cenário: continuidade_presumida_contraria_registro / decisao_cliente_presumida
    Dado que os fatos documentados do recorte são {"alternativa":"continuidade_presumida_contraria_registro","opcao_cliente":"decisao_cliente_presumida"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--continuidade-presumida-contraria-registro-aplicabilidade--7afd8acc0116
  Cenário: continuidade_presumida_contraria_registro / aplicabilidade_ou_opcao_incerta
    Dado que os fatos documentados do recorte são {"alternativa":"continuidade_presumida_contraria_registro","opcao_cliente":"aplicabilidade_ou_opcao_incerta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--alternativa-nao-documentada-opcao-registrada-quando-apli--f1f715ecee11
  Cenário: alternativa_nao_documentada / opcao_registrada_quando_aplicavel
    Dado que os fatos documentados do recorte são {"alternativa":"alternativa_nao_documentada","opcao_cliente":"opcao_registrada_quando_aplicavel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--alternativa-nao-documentada-decisao-cliente-presumida--915cfb785a56
  Cenário: alternativa_nao_documentada / decisao_cliente_presumida
    Dado que os fatos documentados do recorte são {"alternativa":"alternativa_nao_documentada","opcao_cliente":"decisao_cliente_presumida"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--alternativa-nao-documentada-aplicabilidade-ou-opcao-ince--35819046d36c
  Cenário: alternativa_nao_documentada / aplicabilidade_ou_opcao_incerta
    Dado que os fatos documentados do recorte são {"alternativa":"alternativa_nao_documentada","opcao_cliente":"aplicabilidade_ou_opcao_incerta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
