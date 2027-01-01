# language: pt
@requirement_REQ-RC17-R30 @rule_BR-RC17-R30 @rule_BR-RC17-art-10-inc-I-base
Funcionalidade: Efetivação da alteração exclusiva de nome

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--efetivacao-documentada-no-prazo--a7821081c663
  Cenário: Efetivação documentada no prazo
    Dado que os fatos documentados do recorte são {"enquadramentoMarco":"ALTERACAO_EXCLUSIVA_MARCO_DOCUMENTADO","efetivacaoNome":"EFETIVADA_NO_PRAZO_COM_EVIDENCIA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--prazo-vencido-e-nome-nao-efetivado--584fc3767c87
  Cenário: Prazo vencido e nome não efetivado
    Dado que os fatos documentados do recorte são {"enquadramentoMarco":"ALTERACAO_EXCLUSIVA_MARCO_DOCUMENTADO","efetivacaoNome":"PRAZO_VENCIDO_SEM_EFETIVACAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--abertura-nao-prova-efetivacao--f23ac20b95d6
  Cenário: Abertura não prova efetivação
    Dado que os fatos documentados do recorte são {"enquadramentoMarco":"ALTERACAO_EXCLUSIVA_MARCO_DOCUMENTADO","efetivacaoNome":"EFETIVACAO_OU_CONTAGEM_INDETERMINADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--alteracao-nao-exclusiva--17f11df0da85
  Cenário: Alteração não exclusiva
    Dado que os fatos documentados do recorte são {"enquadramentoMarco":"ALTERACAO_NAO_EXCLUSIVA_DOCUMENTADA","efetivacaoNome":"EFETIVADA_NO_PRAZO_COM_EVIDENCIA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--marco-incerto--37dc66840e92
  Cenário: Marco incerto
    Dado que os fatos documentados do recorte são {"enquadramentoMarco":"ESCOPO_OU_MARCO_INDETERMINADO","efetivacaoNome":"PRAZO_VENCIDO_SEM_EFETIVACAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
