# language: pt
@requirement_REQ-RC17-R18 @rule_BR-RC17-R18
Funcionalidade: Identificação pública da condição de parceira

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--condicao-explicitada-na-peca-identificada--1b30bfc69757
  Cenário: Condição explicitada na peça identificada
    Dado que os fatos documentados do recorte são {"contextoParceiro":"ENTIDADE_VINCULO_CANAL_IDENTIFICADOS","condicaoDivulgada":"CONDICAO_EXPLICITADA_NA_REVISAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--condicao-nao-explicitada--ec9cc6db7a42
  Cenário: Condição não explicitada
    Dado que os fatos documentados do recorte são {"contextoParceiro":"ENTIDADE_VINCULO_CANAL_IDENTIFICADOS","condicaoDivulgada":"CONDICAO_NAO_EXPLICITADA_NA_REVISAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--sem-analise-humana--7f12623482e2
  Cenário: Sem análise humana
    Dado que os fatos documentados do recorte são {"contextoParceiro":"ENTIDADE_VINCULO_CANAL_IDENTIFICADOS","condicaoDivulgada":"SEM_REVISAO_HUMANA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--vinculo-incerto--06180c105ccb
  Cenário: Vínculo incerto
    Dado que os fatos documentados do recorte são {"contextoParceiro":"VINCULO_INDETERMINADO","condicaoDivulgada":"CONDICAO_EXPLICITADA_NA_REVISAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--peca-nao-comprovada--004e2377d008
  Cenário: Peça não comprovada
    Dado que os fatos documentados do recorte são {"contextoParceiro":"EVIDENCIA_CONTEUDO_AUSENTE","condicaoDivulgada":"CONDICAO_NAO_EXPLICITADA_NA_REVISAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
