# language: pt
@requirement_REQ-RC17-R05 @rule_BR-RC17-R05
Funcionalidade: Conferência de termos do conglomerado

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--tipo-constante-da-composicao-documentada--40cc07b2d86a
  Cenário: Tipo constante da composição documentada
    Dado que os fatos documentados do recorte são {"composicaoConglomerado":"LISTA_COM_FONTE","termoInstitucional":"TIPO_INTEGRANTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--termo-de-tipo-nao-integrante--9e540eb103b1
  Cenário: Termo de tipo não integrante
    Dado que os fatos documentados do recorte são {"composicaoConglomerado":"LISTA_COM_FONTE","termoInstitucional":"TIPO_SUJEITO_AUTORIZACAO_NAO_INTEGRANTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--termo-sem-classificacao--fc45fdc3297b
  Cenário: Termo sem classificação
    Dado que os fatos documentados do recorte são {"composicaoConglomerado":"LISTA_COM_FONTE","termoInstitucional":"SIGNIFICADO_INDETERMINADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--composicao-sem-fonte--543249655205
  Cenário: Composição sem fonte
    Dado que os fatos documentados do recorte são {"composicaoConglomerado":"SEM_FONTE","termoInstitucional":"TIPO_INTEGRANTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--composicao-incerta-mesmo-com-indicio--0ee84440893e
  Cenário: Composição incerta mesmo com indício
    Dado que os fatos documentados do recorte são {"composicaoConglomerado":"INDETERMINADA","termoInstitucional":"TIPO_SUJEITO_AUTORIZACAO_NAO_INTEGRANTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
