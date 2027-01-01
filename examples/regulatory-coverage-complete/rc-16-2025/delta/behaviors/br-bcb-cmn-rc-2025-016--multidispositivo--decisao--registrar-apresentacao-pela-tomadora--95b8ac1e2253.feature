# language: pt
@requirement_REQ-RC16-R62 @rule_BR-RC16-R62
Funcionalidade: Registrar apresentação pela tomadora

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--nao-exercida-ou-prestadora-por-servico-identificada-nao--ff5960019265
  Cenário: nao_exercida_ou_prestadora_por_servico_identificada / nao_exercida_ou_visivel_acessivel
    Dado que os fatos documentados do recorte são {"multiplas_prestadoras":"nao_exercida_ou_prestadora_por_servico_identificada","identificacao_propria":"nao_exercida_ou_visivel_acessivel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--nao-exercida-ou-prestadora-por-servico-identificada-toma--e1fb5e3fcdae
  Cenário: nao_exercida_ou_prestadora_por_servico_identificada / tomadora_identificada_em_substituicao_prestadora
    Dado que os fatos documentados do recorte são {"multiplas_prestadoras":"nao_exercida_ou_prestadora_por_servico_identificada","identificacao_propria":"tomadora_identificada_em_substituicao_prestadora"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--nao-exercida-ou-prestadora-por-servico-identificada-evid--508000ca54a7
  Cenário: nao_exercida_ou_prestadora_por_servico_identificada / evidencia_incerta
    Dado que os fatos documentados do recorte são {"multiplas_prestadoras":"nao_exercida_ou_prestadora_por_servico_identificada","identificacao_propria":"evidencia_incerta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--informacao-atribui-prestadora-errada-nao-exercida-ou-vis--61acfc0a2699
  Cenário: informacao_atribui_prestadora_errada / nao_exercida_ou_visivel_acessivel
    Dado que os fatos documentados do recorte são {"multiplas_prestadoras":"informacao_atribui_prestadora_errada","identificacao_propria":"nao_exercida_ou_visivel_acessivel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--informacao-atribui-prestadora-errada-tomadora-identifica--12fafa63f41c
  Cenário: informacao_atribui_prestadora_errada / tomadora_identificada_em_substituicao_prestadora
    Dado que os fatos documentados do recorte são {"multiplas_prestadoras":"informacao_atribui_prestadora_errada","identificacao_propria":"tomadora_identificada_em_substituicao_prestadora"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--informacao-atribui-prestadora-errada-evidencia-incerta--2bcaa1a274c7
  Cenário: informacao_atribui_prestadora_errada / evidencia_incerta
    Dado que os fatos documentados do recorte são {"multiplas_prestadoras":"informacao_atribui_prestadora_errada","identificacao_propria":"evidencia_incerta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--exercicio-ou-identificacao-incerta-nao-exercida-ou-visiv--4bb749b9aa9e
  Cenário: exercicio_ou_identificacao_incerta / nao_exercida_ou_visivel_acessivel
    Dado que os fatos documentados do recorte são {"multiplas_prestadoras":"exercicio_ou_identificacao_incerta","identificacao_propria":"nao_exercida_ou_visivel_acessivel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--exercicio-ou-identificacao-incerta-tomadora-identificada--f9c8d8a6f8a0
  Cenário: exercicio_ou_identificacao_incerta / tomadora_identificada_em_substituicao_prestadora
    Dado que os fatos documentados do recorte são {"multiplas_prestadoras":"exercicio_ou_identificacao_incerta","identificacao_propria":"tomadora_identificada_em_substituicao_prestadora"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--exercicio-ou-identificacao-incerta-evidencia-incerta--5ff675a56c35
  Cenário: exercicio_ou_identificacao_incerta / evidencia_incerta
    Dado que os fatos documentados do recorte são {"multiplas_prestadoras":"exercicio_ou_identificacao_incerta","identificacao_propria":"evidencia_incerta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
