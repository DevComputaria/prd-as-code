# language: pt
@requirement_REQ-RC17-R19 @rule_BR-RC17-R19 @rule_BR-RC17-art-8-par-1-base
Funcionalidade: Prazo e conclusão de adequação de vínculo anterior

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--medidas-concluidas-no-prazo-avaliado--4be469a54f60
  Cenário: Medidas concluídas no prazo avaliado
    Dado que os fatos documentados do recorte são {"vinculoPrazo":"ANTERIOR_MARCO_E_CONTAGEM_DOCUMENTADOS","conclusaoAdequacao":"MEDIDAS_CONCLUIDAS_NO_PRAZO_COM_EVIDENCIA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--vencimento-sem-conclusao--fbf491db7c15
  Cenário: Vencimento sem conclusão
    Dado que os fatos documentados do recorte são {"vinculoPrazo":"ANTERIOR_MARCO_E_CONTAGEM_DOCUMENTADOS","conclusaoAdequacao":"SEM_CONCLUSAO_NO_PRAZO_VENCIDO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--conclusao-sem-prova--fce44b167acc
  Cenário: Conclusão sem prova
    Dado que os fatos documentados do recorte são {"vinculoPrazo":"ANTERIOR_MARCO_E_CONTAGEM_DOCUMENTADOS","conclusaoAdequacao":"CONCLUSAO_OU_PRAZO_NAO_DETERMINADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--fora-de-escopo-requer-revisao-propria--eb16dfdf4b02
  Cenário: Fora de escopo requer revisão própria
    Dado que os fatos documentados do recorte são {"vinculoPrazo":"VINCULO_POSTERIOR_OU_EXCECAO_DOCUMENTADA","conclusaoAdequacao":"MEDIDAS_CONCLUIDAS_NO_PRAZO_COM_EVIDENCIA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--contagem-nao-determinada--9de1f59622eb
  Cenário: Contagem não determinada
    Dado que os fatos documentados do recorte são {"vinculoPrazo":"DATAS_OU_CONTAGEM_INDETERMINADAS","conclusaoAdequacao":"SEM_CONCLUSAO_NO_PRAZO_VENCIDO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
