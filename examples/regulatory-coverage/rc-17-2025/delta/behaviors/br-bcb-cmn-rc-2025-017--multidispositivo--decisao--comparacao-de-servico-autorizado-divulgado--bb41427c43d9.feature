# language: pt
@requirement_REQ-RC17-R14 @rule_BR-RC17-R14 @rule_BR-RC17-art-7-inc-II-base
Funcionalidade: Comparação de serviço autorizado divulgado

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--servico-autorizado-encontrado--7154dccbd43d
  Cenário: Serviço autorizado encontrado
    Dado que os fatos documentados do recorte são {"categoriaServico":"CATEGORIA_E_AUTORIZACAO_DOCUMENTADAS","divulgacaoServico":"SERVICO_PRESENTE_COM_REVISAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--servico-ausente-da-peca--eada9c70719d
  Cenário: Serviço ausente da peça
    Dado que os fatos documentados do recorte são {"categoriaServico":"CATEGORIA_E_AUTORIZACAO_DOCUMENTADAS","divulgacaoServico":"SERVICO_OMITIDO_OU_DIVERGENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--alcance-nao-revisado--63af6891045b
  Cenário: Alcance não revisado
    Dado que os fatos documentados do recorte são {"categoriaServico":"CATEGORIA_E_AUTORIZACAO_DOCUMENTADAS","divulgacaoServico":"ALCANCE_OU_CLAREZA_INCERTOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--categoria-nao-determinada--1a13103e731a
  Cenário: Categoria não determinada
    Dado que os fatos documentados do recorte são {"categoriaServico":"CATEGORIA_INCERTA","divulgacaoServico":"SERVICO_PRESENTE_COM_REVISAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--autorizacao-sem-prova--dbf47c988bc2
  Cenário: Autorização sem prova
    Dado que os fatos documentados do recorte são {"categoriaServico":"AUTORIZACAO_SEM_EVIDENCIA","divulgacaoServico":"SERVICO_PRESENTE_COM_REVISAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
