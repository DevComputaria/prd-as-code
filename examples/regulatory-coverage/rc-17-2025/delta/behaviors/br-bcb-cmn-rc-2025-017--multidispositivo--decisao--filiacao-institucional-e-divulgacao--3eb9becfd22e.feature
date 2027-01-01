# language: pt
@requirement_REQ-RC17-R15 @rule_BR-RC17-R15 @rule_BR-RC17-art-7-inc-III-base
Funcionalidade: Filiação institucional e divulgação

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--filiacao-correspondente-a-fonte--e17051c90942
  Cenário: Filiação correspondente à fonte
    Dado que os fatos documentados do recorte são {"filiacao":"FILIACAO_COMPROVADA","conteudoFiliacao":"FILIACAO_CORRESPONDENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--filiacao-comprovada-mas-omitida--07a94a8c8e75
  Cenário: Filiação comprovada mas omitida
    Dado que os fatos documentados do recorte são {"filiacao":"FILIACAO_COMPROVADA","conteudoFiliacao":"FILIACAO_OMITIDA_OU_DIVERGENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--sem-avaliacao-da-peca--b0bcb1de31f7
  Cenário: Sem avaliação da peça
    Dado que os fatos documentados do recorte são {"filiacao":"FILIACAO_COMPROVADA","conteudoFiliacao":"CONTEUDO_NAO_AVALIADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--nao-aplicabilidade-requer-revisao-propria--8924432f371e
  Cenário: Não aplicabilidade requer revisão própria
    Dado que os fatos documentados do recorte são {"filiacao":"NAO_APLICABILIDADE_DOCUMENTADA","conteudoFiliacao":"CONTEUDO_NAO_AVALIADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--filiacao-indeterminada--5fb6351aa656
  Cenário: Filiação indeterminada
    Dado que os fatos documentados do recorte são {"filiacao":"FILIACAO_INDETERMINADA","conteudoFiliacao":"FILIACAO_OMITIDA_OU_DIVERGENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
