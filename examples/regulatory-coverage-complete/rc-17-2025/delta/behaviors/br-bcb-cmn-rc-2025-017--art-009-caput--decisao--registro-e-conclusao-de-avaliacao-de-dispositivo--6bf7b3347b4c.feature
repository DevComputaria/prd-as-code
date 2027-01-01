# language: pt
@requirement_REQ-RC17-R22 @rule_BR-RC17-R22 @rule_BR-RC17-art-9-caput-base
Funcionalidade: Registro e conclusão de avaliação de dispositivo

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-caput--cenario--resultado-com-trilha-de-revisao--c47c252e78a1
  Cenário: Resultado com trilha de revisão
    Dado que os fatos documentados do recorte são {"registroAvaliacao":"VERSAO_DATA_RESPONSAVEL_ORIGEM_E_JUSTIFICATIVA_PRESENTES","estadoDispositivo":"RESULTADO_DOCUMENTADO_COM_TRILHA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-caput--cenario--desacordo-documentado--41f08d4b387f
  Cenário: Desacordo documentado
    Dado que os fatos documentados do recorte são {"registroAvaliacao":"VERSAO_DATA_RESPONSAVEL_ORIGEM_E_JUSTIFICATIVA_PRESENTES","estadoDispositivo":"DESACORDO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-caput--cenario--lacuna-ou-evidencia-insuficiente--02fedb6234df
  Cenário: Lacuna ou evidência insuficiente
    Dado que os fatos documentados do recorte são {"registroAvaliacao":"VERSAO_DATA_RESPONSAVEL_ORIGEM_E_JUSTIFICATIVA_PRESENTES","estadoDispositivo":"LACUNA_OU_EVIDENCIA_INSUFICIENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-caput--cenario--origem-ausente-mesmo-com-resultado--75b82deb2f7a
  Cenário: Origem ausente mesmo com resultado
    Dado que os fatos documentados do recorte são {"registroAvaliacao":"REFERENCIA_OU_JUSTIFICATIVA_AUSENTE","estadoDispositivo":"RESULTADO_DOCUMENTADO_COM_TRILHA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-caput--cenario--responsavel-ausente-apesar-de-desacordo-alegado--61c1ef87c846
  Cenário: Responsável ausente apesar de desacordo alegado
    Dado que os fatos documentados do recorte são {"registroAvaliacao":"VERSAO_OU_RESPONSAVEL_AUSENTE","estadoDispositivo":"DESACORDO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
