# language: pt
@requirement_REQ-RC16-R37 @rule_BR-RC16-R37 @rule_BR-RC16-art-7-par-3-base
Funcionalidade: Registrar recursos e competências de gestão

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-003--cenario--recurso-e-responsavel-registrados-competencia-com-eviden--1191578a1067
  Cenário: recurso_e_responsavel_registrados / competencia_com_evidencia
    Dado que os fatos documentados do recorte são {"recurso":"recurso_e_responsavel_registrados","competencia":"competencia_com_evidencia"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-003--cenario--recurso-e-responsavel-registrados-lacuna-competencia-doc--cbcae24d1740
  Cenário: recurso_e_responsavel_registrados / lacuna_competencia_documentada
    Dado que os fatos documentados do recorte são {"recurso":"recurso_e_responsavel_registrados","competencia":"lacuna_competencia_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-003--cenario--recurso-e-responsavel-registrados-competencia-nao-avalia--8337f213477a
  Cenário: recurso_e_responsavel_registrados / competencia_nao_avaliada
    Dado que os fatos documentados do recorte são {"recurso":"recurso_e_responsavel_registrados","competencia":"competencia_nao_avaliada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-003--cenario--recurso-vinculado-contrato-errado-competencia-com-eviden--01b403a789f2
  Cenário: recurso_vinculado_contrato_errado / competencia_com_evidencia
    Dado que os fatos documentados do recorte são {"recurso":"recurso_vinculado_contrato_errado","competencia":"competencia_com_evidencia"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-003--cenario--recurso-vinculado-contrato-errado-lacuna-competencia-doc--8abf0628aa17
  Cenário: recurso_vinculado_contrato_errado / lacuna_competencia_documentada
    Dado que os fatos documentados do recorte são {"recurso":"recurso_vinculado_contrato_errado","competencia":"lacuna_competencia_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-003--cenario--recurso-vinculado-contrato-errado-competencia-nao-avalia--6dc2013d7976
  Cenário: recurso_vinculado_contrato_errado / competencia_nao_avaliada
    Dado que os fatos documentados do recorte são {"recurso":"recurso_vinculado_contrato_errado","competencia":"competencia_nao_avaliada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-003--cenario--recurso-desconhecido-competencia-com-evidencia--24ea24c1ce3d
  Cenário: recurso_desconhecido / competencia_com_evidencia
    Dado que os fatos documentados do recorte são {"recurso":"recurso_desconhecido","competencia":"competencia_com_evidencia"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-003--cenario--recurso-desconhecido-lacuna-competencia-documentada--aa48ace00d84
  Cenário: recurso_desconhecido / lacuna_competencia_documentada
    Dado que os fatos documentados do recorte são {"recurso":"recurso_desconhecido","competencia":"lacuna_competencia_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-003--cenario--recurso-desconhecido-competencia-nao-avaliada--8beecfb7e554
  Cenário: recurso_desconhecido / competencia_nao_avaliada
    Dado que os fatos documentados do recorte são {"recurso":"recurso_desconhecido","competencia":"competencia_nao_avaliada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
