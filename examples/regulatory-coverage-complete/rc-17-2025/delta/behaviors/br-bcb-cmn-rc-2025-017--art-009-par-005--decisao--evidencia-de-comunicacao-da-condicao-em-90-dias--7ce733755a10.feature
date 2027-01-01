# language: pt
@requirement_REQ-RC17-art-9-par-5-base-CONSTRAINT @rule_BR-RC17-art-9-par-5-base
Funcionalidade: Evidência de comunicação da condição em 90 dias

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-005--cenario--comunicacao-inicial-e-intervalo-ate-90-documentados--953b8d7102fe
  Cenário: Comunicação inicial e intervalo até 90 documentados
    Dado que os fatos documentados do recorte são {"eventosEnquadramento":"ENQUADRAMENTO_FORMA_COMPROVANTE_E_VIGENCIA_IDENTIFICADOS","intervaloInicial":"DIAS_ATE_90_DESDE_VIGENCIA_DOCUMENTADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-005--cenario--intervalo-inicial-acima-de-90-documentado--dcf1a6ba71d5
  Cenário: Intervalo inicial acima de 90 documentado
    Dado que os fatos documentados do recorte são {"eventosEnquadramento":"ENQUADRAMENTO_FORMA_COMPROVANTE_E_VIGENCIA_IDENTIFICADOS","intervaloInicial":"DIAS_ACIMA_90_DESDE_VIGENCIA_DOCUMENTADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-005--cenario--marco-nao-confirmado--b55d1a12db30
  Cenário: Marco não confirmado
    Dado que os fatos documentados do recorte são {"eventosEnquadramento":"ENQUADRAMENTO_FORMA_COMPROVANTE_E_VIGENCIA_IDENTIFICADOS","intervaloInicial":"MARCO_OU_CONTAGEM_INDETERMINADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-005--cenario--so-comunicacao-posterior-documentada--f9bb9b07aaf7
  Cenário: Só comunicação posterior documentada
    Dado que os fatos documentados do recorte são {"eventosEnquadramento":"SO_COMUNICACAO_POSTERIOR_DOCUMENTADA","intervaloInicial":"DIAS_ATE_90_DESDE_VIGENCIA_DOCUMENTADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-005--cenario--forma-ou-enquadramento-indefinidos--583d58b6993f
  Cenário: Forma ou enquadramento indefinidos
    Dado que os fatos documentados do recorte são {"eventosEnquadramento":"FORMA_OU_ENQUADRAMENTO_INDETERMINADOS","intervaloInicial":"DIAS_ACIMA_90_DESDE_VIGENCIA_DOCUMENTADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
