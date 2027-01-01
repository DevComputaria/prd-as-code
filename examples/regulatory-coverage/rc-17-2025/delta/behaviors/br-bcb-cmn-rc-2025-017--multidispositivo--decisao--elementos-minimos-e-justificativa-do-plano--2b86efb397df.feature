# language: pt
@requirement_REQ-RC17-R24 @rule_BR-RC17-R24 @rule_BR-RC17-art-9-par-2-inc-I-base @rule_BR-RC17-art-9-par-2-inc-I-steps @rule_BR-RC17-art-9-par-2-inc-I-procedures @rule_BR-RC17-art-9-par-2-inc-I-duration
Funcionalidade: Elementos mínimos e justificativa do plano

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--campos-e-justificativa-estao-registrados--9a26a9df1d6d
  Cenário: Campos e justificativa estão registrados
    Dado que os fatos documentados do recorte são {"planoVersionado":"VERSAO_E_LACUNAS_IDENTIFICADAS","camposJustificativa":"CAMPOS_E_JUSTIFICATIVA_REGISTRADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--prazo-ou-etapa-ausente--3c030d5b14f2
  Cenário: Prazo ou etapa ausente
    Dado que os fatos documentados do recorte são {"planoVersionado":"VERSAO_E_LACUNAS_IDENTIFICADAS","camposJustificativa":"CAMPO_MINIMO_AUSENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--complexidade-sem-avaliacao--450a8b1d2480
  Cenário: Complexidade sem avaliação
    Dado que os fatos documentados do recorte são {"planoVersionado":"VERSAO_E_LACUNAS_IDENTIFICADAS","camposJustificativa":"COMPLEXIDADE_NAO_AVALIADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--plano-nao-versionado--fc35192074ae
  Cenário: Plano não versionado
    Dado que os fatos documentados do recorte são {"planoVersionado":"PLANO_SEM_VERSAO","camposJustificativa":"CAMPOS_E_JUSTIFICATIVA_REGISTRADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--lacunas-nao-identificadas--82354e9d1db1
  Cenário: Lacunas não identificadas
    Dado que os fatos documentados do recorte são {"planoVersionado":"LACUNAS_NAO_IDENTIFICADAS","camposJustificativa":"CAMPOS_E_JUSTIFICATIVA_REGISTRADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
