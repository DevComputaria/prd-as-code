# language: pt
@requirement_REQ-RC17-R31 @rule_BR-RC17-R31 @rule_BR-RC17-art-10-inc-II-base
Funcionalidade: Marco da comunicação da mudança efetivada

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--avaliacao-usa-o-evento-correto--0e88bca7378e
  Cenário: Avaliação usa o evento correto
    Dado que os fatos documentados do recorte são {"evidenciaEventos":"EFETIVACAO_E_COMUNICACAO_PROPRIA_COMPROVADAS","marcoAvaliacao":"MARCO_EFETIVACAO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--avaliacao-usa-vigencia-incorretamente--ceac4aa104f2
  Cenário: Avaliação usa vigência incorretamente
    Dado que os fatos documentados do recorte são {"evidenciaEventos":"EFETIVACAO_E_COMUNICACAO_PROPRIA_COMPROVADAS","marcoAvaliacao":"MARCO_VIGENCIA_USADO_INDEVIDAMENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--marco-nao-confirmado--9139fd34bbd4
  Cenário: Marco não confirmado
    Dado que os fatos documentados do recorte são {"evidenciaEventos":"EFETIVACAO_E_COMUNICACAO_PROPRIA_COMPROVADAS","marcoAvaliacao":"MARCO_NAO_CONFIRMADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--so-comunicacao-inicial-existe--c0601e0f1d00
  Cenário: Só comunicação inicial existe
    Dado que os fatos documentados do recorte são {"evidenciaEventos":"SO_COMUNICACAO_INICIAL","marcoAvaliacao":"MARCO_EFETIVACAO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--sobreposicao-nao-esclarecida--cdae9510f109
  Cenário: Sobreposição não esclarecida
    Dado que os fatos documentados do recorte são {"evidenciaEventos":"EVENTOS_OU_SOBREPOSICAO_INDETERMINADOS","marcoAvaliacao":"MARCO_EFETIVACAO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
