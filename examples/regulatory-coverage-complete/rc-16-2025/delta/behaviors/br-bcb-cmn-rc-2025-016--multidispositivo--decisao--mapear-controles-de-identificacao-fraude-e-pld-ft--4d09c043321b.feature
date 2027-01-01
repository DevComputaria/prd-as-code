# language: pt
@requirement_REQ-RC16-R51 @rule_BR-RC16-R51 @rule_BR-RC16-art-10-caput-base @rule_BR-RC16-art-10-inc-I-base @rule_BR-RC16-art-10-inc-II-base @rule_BR-RC16-art-10-inc-III-base
Funcionalidade: Mapear controles de identificação, fraude e PLD-FT

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--politica-e-dominios-identificados-prestadora-preservada--8a31e9772075
  Cenário: politica_e_dominios_identificados / prestadora_preservada
    Dado que os fatos documentados do recorte são {"controles":"politica_e_dominios_identificados","responsavel":"prestadora_preservada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--politica-e-dominios-identificados-responsabilidade-trans--18a9dd457dfd
  Cenário: politica_e_dominios_identificados / responsabilidade_transferida_a_tomadora
    Dado que os fatos documentados do recorte são {"controles":"politica_e_dominios_identificados","responsavel":"responsabilidade_transferida_a_tomadora"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--politica-e-dominios-identificados-responsabilidade-nao-d--e90d4ea7c216
  Cenário: politica_e_dominios_identificados / responsabilidade_nao_documentada
    Dado que os fatos documentados do recorte são {"controles":"politica_e_dominios_identificados","responsavel":"responsabilidade_nao_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--dominio-confirmadamente-omitido-prestadora-preservada--5f20e0475f12
  Cenário: dominio_confirmadamente_omitido / prestadora_preservada
    Dado que os fatos documentados do recorte são {"controles":"dominio_confirmadamente_omitido","responsavel":"prestadora_preservada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--dominio-confirmadamente-omitido-responsabilidade-transfe--60bfd72634bf
  Cenário: dominio_confirmadamente_omitido / responsabilidade_transferida_a_tomadora
    Dado que os fatos documentados do recorte são {"controles":"dominio_confirmadamente_omitido","responsavel":"responsabilidade_transferida_a_tomadora"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--dominio-confirmadamente-omitido-responsabilidade-nao-doc--074b0e1ce786
  Cenário: dominio_confirmadamente_omitido / responsabilidade_nao_documentada
    Dado que os fatos documentados do recorte são {"controles":"dominio_confirmadamente_omitido","responsavel":"responsabilidade_nao_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--politicas-nao-disponiveis-prestadora-preservada--2c6ffad437ff
  Cenário: politicas_nao_disponiveis / prestadora_preservada
    Dado que os fatos documentados do recorte são {"controles":"politicas_nao_disponiveis","responsavel":"prestadora_preservada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--politicas-nao-disponiveis-responsabilidade-transferida-a--a190acf254c0
  Cenário: politicas_nao_disponiveis / responsabilidade_transferida_a_tomadora
    Dado que os fatos documentados do recorte são {"controles":"politicas_nao_disponiveis","responsavel":"responsabilidade_transferida_a_tomadora"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--politicas-nao-disponiveis-responsabilidade-nao-documenta--4a1d67cb7cb7
  Cenário: politicas_nao_disponiveis / responsabilidade_nao_documentada
    Dado que os fatos documentados do recorte são {"controles":"politicas_nao_disponiveis","responsavel":"responsabilidade_nao_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
