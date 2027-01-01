# language: pt
@requirement_REQ-RC17-R27 @rule_BR-RC17-R27
Funcionalidade: Exclusividade da alteração de nome

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--mudanca-exclusiva-documentada-e-vinculada--262e03497306
  Cenário: Mudança exclusiva documentada e vinculada
    Dado que os fatos documentados do recorte são {"levantamento":"LACUNAS_INVENTARIADAS_COM_EVIDENCIA","escopoAlteracao":"APENAS_NOME_COM_ACOMPANHAMENTO_VINCULADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--outra-lacuna-conhecida--24c8d913eb52
  Cenário: Outra lacuna conhecida
    Dado que os fatos documentados do recorte são {"levantamento":"LACUNAS_INVENTARIADAS_COM_EVIDENCIA","escopoAlteracao":"OUTRA_LACUNA_DOCUMENTADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--escopo-ou-acompanhamento-indeterminado--afba4ef9e9cf
  Cenário: Escopo ou acompanhamento indeterminado
    Dado que os fatos documentados do recorte são {"levantamento":"LACUNAS_INVENTARIADAS_COM_EVIDENCIA","escopoAlteracao":"ESCOPO_OU_VINCULO_INDETERMINADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--levantamento-parcial--52a0261622a4
  Cenário: Levantamento parcial
    Dado que os fatos documentados do recorte são {"levantamento":"LEVANTAMENTO_INCOMPLETO","escopoAlteracao":"APENAS_NOME_COM_ACOMPANHAMENTO_VINCULADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--sem-levantamento--70a46b3322c8
  Cenário: Sem levantamento
    Dado que os fatos documentados do recorte são {"levantamento":"LEVANTAMENTO_AUSENTE","escopoAlteracao":"OUTRA_LACUNA_DOCUMENTADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
