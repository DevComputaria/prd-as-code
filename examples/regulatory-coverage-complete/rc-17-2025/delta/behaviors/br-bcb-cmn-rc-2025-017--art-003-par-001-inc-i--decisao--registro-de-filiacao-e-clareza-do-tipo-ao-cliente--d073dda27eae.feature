# language: pt
@requirement_REQ-RC17-R04 @rule_BR-RC17-R04
Funcionalidade: Registro de filiação e clareza do tipo ao cliente

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-003-par-001-inc-i--cenario--filiacao-e-clareza-documentadas--3c50528cb9a2
  Cenário: Filiação e clareza documentadas
    Dado que os fatos documentados do recorte são {"filiacaoPrudencial":"NOME_INSTITUICAO_CONGLOMERADO_E_FILIACAO_DOCUMENTADOS","revisaoTipoVinculada":"TIPO_CLARO_COM_REVISOES_VINCULADAS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-003-par-001-inc-i--cenario--cliente-nao-reconhece-tipo-segundo-avaliacao--f738f37d083b
  Cenário: Cliente não reconhece tipo segundo avaliação
    Dado que os fatos documentados do recorte são {"filiacaoPrudencial":"NOME_INSTITUICAO_CONGLOMERADO_E_FILIACAO_DOCUMENTADOS","revisaoTipoVinculada":"REVISAO_IDENTIFICA_TIPO_NAO_CLARO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-003-par-001-inc-i--cenario--revisao-do-inciso-ii-ou-art2-ausente--d17eaf169368
  Cenário: Revisão do inciso II ou art2 ausente
    Dado que os fatos documentados do recorte são {"filiacaoPrudencial":"NOME_INSTITUICAO_CONGLOMERADO_E_FILIACAO_DOCUMENTADOS","revisaoTipoVinculada":"CLAREZA_OU_VINCULO_DE_REVISAO_AUSENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-003-par-001-inc-i--cenario--nome-apresentado-sem-evidencia-de-filiacao--5eb65562b639
  Cenário: Nome apresentado sem evidência de filiação
    Dado que os fatos documentados do recorte são {"filiacaoPrudencial":"FILIACAO_NAO_COMPROVADA","revisaoTipoVinculada":"TIPO_CLARO_COM_REVISOES_VINCULADAS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-003-par-001-inc-i--cenario--filiacao-indeterminada-e-clareza-desfavoravel--38efc16fb612
  Cenário: Filiação indeterminada e clareza desfavorável
    Dado que os fatos documentados do recorte são {"filiacaoPrudencial":"FILIACAO_INDETERMINADA","revisaoTipoVinculada":"REVISAO_IDENTIFICA_TIPO_NAO_CLARO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
