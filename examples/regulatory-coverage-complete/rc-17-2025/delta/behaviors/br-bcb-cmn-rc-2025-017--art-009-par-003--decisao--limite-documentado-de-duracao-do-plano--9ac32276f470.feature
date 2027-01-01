# language: pt
@requirement_REQ-RC17-art-9-par-3-base-CONSTRAINT @rule_BR-RC17-art-9-par-3-base
Funcionalidade: Limite documentado de duração do plano

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-003--cenario--duracao-do-plano-ate-um-ano--018558c0e922
  Cenário: Duração do plano até um ano
    Dado que os fatos documentados do recorte são {"referenciaPrazo":"PRAZO_PREVISTO_E_FUNDAMENTO_DOCUMENTADOS","intervaloDuracao":"ATE_UM_ANO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-003--cenario--duracao-acima-de-um-ano--4009d18eeadc
  Cenário: Duração acima de um ano
    Dado que os fatos documentados do recorte são {"referenciaPrazo":"PRAZO_PREVISTO_E_FUNDAMENTO_DOCUMENTADOS","intervaloDuracao":"SUPERIOR_A_UM_ANO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-003--cenario--contagem-indeterminada--afba7735ab06
  Cenário: Contagem indeterminada
    Dado que os fatos documentados do recorte são {"referenciaPrazo":"PRAZO_PREVISTO_E_FUNDAMENTO_DOCUMENTADOS","intervaloDuracao":"CONTAGEM_INDETERMINADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-003--cenario--referencia-e-prazo-de-apresentacao-nao-duracao--f0a8732403ca
  Cenário: Referência é prazo de apresentação, não duração
    Dado que os fatos documentados do recorte são {"referenciaPrazo":"SO_PRAZO_DE_APRESENTACAO_REFERENCIADO","intervaloDuracao":"ATE_UM_ANO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-003--cenario--prazo-previsto-ausente--0e311eedc127
  Cenário: Prazo previsto ausente
    Dado que os fatos documentados do recorte são {"referenciaPrazo":"PRAZO_PREVISTO_AUSENTE","intervaloDuracao":"SUPERIOR_A_UM_ANO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
