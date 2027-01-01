# language: pt
@requirement_REQ-RC17-R13 @rule_BR-RC17-R13 @rule_BR-RC17-art-7-inc-I-base
Funcionalidade: Comparação de atividade específica divulgada

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--atividade-presente-e-revisada--68ddfedda80b
  Cenário: Atividade presente e revisada
    Dado que os fatos documentados do recorte são {"inventarioAtividade":"ATIVIDADE_COM_FONTE_E_PECA_VERSIONADA","conteudoAtividade":"ATIVIDADE_PRESENTE_COM_REVISAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--atividade-omitida--6e205f7a284f
  Cenário: Atividade omitida
    Dado que os fatos documentados do recorte são {"inventarioAtividade":"ATIVIDADE_COM_FONTE_E_PECA_VERSIONADA","conteudoAtividade":"ATIVIDADE_OMITIDA_OU_DIVERGENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--avaliacao-de-clareza-ausente--984345ca453f
  Cenário: Avaliação de clareza ausente
    Dado que os fatos documentados do recorte são {"inventarioAtividade":"ATIVIDADE_COM_FONTE_E_PECA_VERSIONADA","conteudoAtividade":"CLAREZA_NAO_AVALIADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--fonte-nao-consta--26bb939cb763
  Cenário: Fonte não consta
    Dado que os fatos documentados do recorte são {"inventarioAtividade":"INVENTARIO_SEM_FONTE","conteudoAtividade":"ATIVIDADE_PRESENTE_COM_REVISAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--peca-de-terceiro-inacessivel--92b5ed994d74
  Cenário: Peça de terceiro inacessível
    Dado que os fatos documentados do recorte são {"inventarioAtividade":"PECA_NAO_ACESSIVEL","conteudoAtividade":"ATIVIDADE_OMITIDA_OU_DIVERGENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
