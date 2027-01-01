# language: pt
@requirement_REQ-RC17-R26 @rule_BR-RC17-R26 @rule_BR-RC17-art-9-par-3-base
Funcionalidade: Duração prevista do plano

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--prazo-ate-um-ano-documentado--7afe9c857642
  Cenário: Prazo até um ano documentado
    Dado que os fatos documentados do recorte são {"fundamentoPrazo":"PRAZO_E_CONTAGEM_DOCUMENTADOS","duracaoPlano":"ATE_UM_ANO_DOCUMENTADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--prazo-documentado-supera-um-ano--fee9a72b69f8
  Cenário: Prazo documentado supera um ano
    Dado que os fatos documentados do recorte são {"fundamentoPrazo":"PRAZO_E_CONTAGEM_DOCUMENTADOS","duracaoPlano":"SUPERIOR_A_UM_ANO_DOCUMENTADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--duracao-indeterminada--e57363cffa3f
  Cenário: Duração indeterminada
    Dado que os fatos documentados do recorte são {"fundamentoPrazo":"PRAZO_E_CONTAGEM_DOCUMENTADOS","duracaoPlano":"DURACAO_INDETERMINADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--prazo-ausente--cfba52f40daa
  Cenário: Prazo ausente
    Dado que os fatos documentados do recorte são {"fundamentoPrazo":"PRAZO_AUSENTE","duracaoPlano":"ATE_UM_ANO_DOCUMENTADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--contagem-nao-confirmada--a0ce574db145
  Cenário: Contagem não confirmada
    Dado que os fatos documentados do recorte são {"fundamentoPrazo":"CONTAGEM_NAO_CONFIRMADA","duracaoPlano":"SUPERIOR_A_UM_ANO_DOCUMENTADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
