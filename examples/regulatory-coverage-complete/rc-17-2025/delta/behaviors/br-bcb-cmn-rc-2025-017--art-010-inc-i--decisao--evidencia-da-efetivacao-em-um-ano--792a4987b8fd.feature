# language: pt
@requirement_REQ-RC17-art-10-inc-I-base-CONSTRAINT @rule_BR-RC17-art-10-inc-I-base
Funcionalidade: Evidência da efetivação em um ano

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-010-inc-i--cenario--efetivacao-exclusiva-no-intervalo-documentado--42ba720aa761
  Cenário: Efetivação exclusiva no intervalo documentado
    Dado que os fatos documentados do recorte são {"escopoEEvento":"EXCLUSIVIDADE_VIGENCIA_E_EFETIVACAO_COM_EVIDENCIA","intervaloEfetivacao":"ATE_UM_ANO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-010-inc-i--cenario--efetivacao-exclusiva-acima-de-um-ano-documentada--e37e73e48bbd
  Cenário: Efetivação exclusiva acima de um ano documentada
    Dado que os fatos documentados do recorte são {"escopoEEvento":"EXCLUSIVIDADE_VIGENCIA_E_EFETIVACAO_COM_EVIDENCIA","intervaloEfetivacao":"ACIMA_DE_UM_ANO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-010-inc-i--cenario--intervalo-indeterminado--34c520304628
  Cenário: Intervalo indeterminado
    Dado que os fatos documentados do recorte são {"escopoEEvento":"EXCLUSIVIDADE_VIGENCIA_E_EFETIVACAO_COM_EVIDENCIA","intervaloEfetivacao":"CONTAGEM_INDETERMINADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-010-inc-i--cenario--alteracao-nao-exclusiva-requer-revisao-propria--99b9b548e4d7
  Cenário: Alteração não exclusiva requer revisão própria
    Dado que os fatos documentados do recorte são {"escopoEEvento":"ALTERACAO_NAO_EXCLUSIVA_DOCUMENTADA","intervaloEfetivacao":"ATE_UM_ANO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-010-inc-i--cenario--evento-ou-escopo-nao-comprovado--267f27e14c4b
  Cenário: Evento ou escopo não comprovado
    Dado que os fatos documentados do recorte são {"escopoEEvento":"EXCLUSIVIDADE_OU_EFETIVACAO_INDETERMINADA","intervaloEfetivacao":"ACIMA_DE_UM_ANO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
