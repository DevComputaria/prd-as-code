# language: pt
@requirement_REQ-RC17-art-9-par-2-inc-II-base-CONSTRAINT @rule_BR-RC17-art-9-par-2-inc-II-base
Funcionalidade: Eventos de elaboração e apresentação do plano

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-002-inc-ii--cenario--dois-eventos-e-intervalo-ate-120-documentados--3d4b8df1bf38
  Cenário: Dois eventos e intervalo até 120 documentados
    Dado que os fatos documentados do recorte são {"registroEventosPlano":"ELABORACAO_APRESENTACAO_VIGENCIA_E_INCIDENCIA_REFERENCIADAS","intervaloApresentacao":"DIAS_ATE_120_DOCUMENTADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-002-inc-ii--cenario--intervalo-de-apresentacao-acima-de-120-documentado--fb9dfde9356e
  Cenário: Intervalo de apresentação acima de 120 documentado
    Dado que os fatos documentados do recorte são {"registroEventosPlano":"ELABORACAO_APRESENTACAO_VIGENCIA_E_INCIDENCIA_REFERENCIADAS","intervaloApresentacao":"DIAS_ACIMA_DE_120_DOCUMENTADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-002-inc-ii--cenario--contagem-nao-confirmada--6f667657550e
  Cenário: Contagem não confirmada
    Dado que os fatos documentados do recorte são {"registroEventosPlano":"ELABORACAO_APRESENTACAO_VIGENCIA_E_INCIDENCIA_REFERENCIADAS","intervaloApresentacao":"CONTAGEM_OU_DATA_NAO_CONFIRMADAS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-002-inc-ii--cenario--elaboracao-sem-evidencia-de-apresentacao--3bcc2a4233aa
  Cenário: Elaboração sem evidência de apresentação
    Dado que os fatos documentados do recorte são {"registroEventosPlano":"SO_ELABORACAO_DOCUMENTADA","intervaloApresentacao":"DIAS_ATE_120_DOCUMENTADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-002-inc-ii--cenario--incidencia-ou-marco-indefinido--62f4d4dedda6
  Cenário: Incidência ou marco indefinido
    Dado que os fatos documentados do recorte são {"registroEventosPlano":"INCIDENCIA_OU_MARCO_INDETERMINADOS","intervaloApresentacao":"DIAS_ACIMA_DE_120_DOCUMENTADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
