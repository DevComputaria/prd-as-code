# language: pt
@requirement_REQ-RC17-R09 @rule_BR-RC17-R09 @rule_BR-RC17-art-5-par-1-base
Funcionalidade: Apresentação de outra instituição do conglomerado

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-par-001--cenario--composicao-comum-comprovada--e5c2451381b8
  Cenário: Composição comum comprovada
    Dado que os fatos documentados do recorte são {"identidadeEAtoAutorizativo":"DUAS_INSTITUICOES_E_AUTORIZACAO_REFERENCIADAS","filiacaoComum":"AMBAS_INTEGRAM_MESMO_CONGLOMERADO_COM_PROVA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-par-001--cenario--instituicao-indicada-fora-da-composicao--0cf548f3b3d6
  Cenário: Instituição indicada fora da composição
    Dado que os fatos documentados do recorte são {"identidadeEAtoAutorizativo":"DUAS_INSTITUICOES_E_AUTORIZACAO_REFERENCIADAS","filiacaoComum":"INSTITUICAO_FORA_DO_CONGLOMERADO_COM_PROVA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-par-001--cenario--filiacao-sem-comprovacao--83f08e31b994
  Cenário: Filiação sem comprovação
    Dado que os fatos documentados do recorte são {"identidadeEAtoAutorizativo":"DUAS_INSTITUICOES_E_AUTORIZACAO_REFERENCIADAS","filiacaoComum":"FILIACAO_NAO_COMPROVADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-par-001--cenario--referida-nao-identificada-apesar-de-alegacao-de-filiacao--196baf5b12bd
  Cenário: Referida não identificada apesar de alegação de filiação
    Dado que os fatos documentados do recorte são {"identidadeEAtoAutorizativo":"INSTITUICAO_REFERIDA_NAO_IDENTIFICADA","filiacaoComum":"AMBAS_INTEGRAM_MESMO_CONGLOMERADO_COM_PROVA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-par-001--cenario--autorizacao-ausente-e-composicao-divergente--c74f836eb6a4
  Cenário: Autorização ausente e composição divergente
    Dado que os fatos documentados do recorte são {"identidadeEAtoAutorizativo":"AUTORIZACAO_AUSENTE","filiacaoComum":"INSTITUICAO_FORA_DO_CONGLOMERADO_COM_PROVA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
