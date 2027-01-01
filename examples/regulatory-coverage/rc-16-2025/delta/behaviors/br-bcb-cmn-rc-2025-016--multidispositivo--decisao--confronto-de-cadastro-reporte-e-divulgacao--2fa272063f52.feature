# language: pt
@requirement_REQ-RC16-R74 @rule_BR-RC16-R74 @rule_BR-RC16-art-20-caput-base @rule_BR-RC16-art-20-inc-I-base @rule_BR-RC16-art-20-inc-II-base
Funcionalidade: Confronto de cadastro, reporte e divulgação

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--lista-vigente-corresponde-a-publicacao-e-informacao-ao-b--4d812267f237
  Cenário: Lista vigente corresponde a publicação e informação ao BCB
    Dado que os fatos documentados do recorte são {"cadastro":"CONTRATO_VIGENTE_IDENTIFICADO","destinos":"CORRESPONDEM"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--cadastro-de-tomadora-difere-da-publicacao-ou-reporte--29eec0fc7836
  Cenário: Cadastro de tomadora difere da publicação ou reporte
    Dado que os fatos documentados do recorte são {"cadastro":"CONTRATO_VIGENTE_IDENTIFICADO","destinos":"DIVERGEM"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--vigencia-contratual-nao-determinada--f80f524251f7
  Cenário: Vigência contratual não determinada
    Dado que os fatos documentados do recorte são {"cadastro":"ESTADO_INCERTO","destinos":"CORRESPONDEM"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--sem-confirmacao-de-disponibilizacao--af4c29b80dfd
  Cenário: Sem confirmação de disponibilização
    Dado que os fatos documentados do recorte são {"cadastro":"CONTRATO_VIGENTE_IDENTIFICADO","destinos":"SEM_CONFIRMACAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
