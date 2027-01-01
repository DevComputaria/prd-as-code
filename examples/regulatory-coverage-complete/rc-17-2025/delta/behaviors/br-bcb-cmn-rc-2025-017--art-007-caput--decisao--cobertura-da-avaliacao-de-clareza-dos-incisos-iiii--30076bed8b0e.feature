# language: pt
@requirement_REQ-RC17-art-7-caput-base-QUALITY @rule_BR-RC17-art-7-caput-base
Funcionalidade: Cobertura da avaliação de clareza dos incisos I–III

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-007-caput--cenario--revisao-dos-itens-aplicaveis-registrada--77bfbc065460
  Cenário: Revisão dos itens aplicáveis registrada
    Dado que os fatos documentados do recorte são {"filiacaoAplicabilidade":"FILIACAO_OU_NAO_APLICABILIDADE_JUSTIFICADA","avaliacaoItens":"REVISAO_ITENS_I_II_E_III_APLICAVEL_REGISTRADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-007-caput--cenario--deficiencia-identificada-em-item-aplicavel--51d4b40d645c
  Cenário: Deficiência identificada em item aplicável
    Dado que os fatos documentados do recorte são {"filiacaoAplicabilidade":"FILIACAO_OU_NAO_APLICABILIDADE_JUSTIFICADA","avaliacaoItens":"ITEM_APLICAVEL_COM_DEFICIENCIA_DOCUMENTADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-007-caput--cenario--item-sem-revisao--c57ea47115e3
  Cenário: Item sem revisão
    Dado que os fatos documentados do recorte são {"filiacaoAplicabilidade":"FILIACAO_OU_NAO_APLICABILIDADE_JUSTIFICADA","avaliacaoItens":"REVISAO_DE_ITEM_AUSENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-007-caput--cenario--filiacao-sem-prova--e706199e4274
  Cenário: Filiação sem prova
    Dado que os fatos documentados do recorte são {"filiacaoAplicabilidade":"FILIACAO_SEM_EVIDENCIA","avaliacaoItens":"REVISAO_ITENS_I_II_E_III_APLICAVEL_REGISTRADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-007-caput--cenario--aplicabilidade-indeterminada--f932affb3c4d
  Cenário: Aplicabilidade indeterminada
    Dado que os fatos documentados do recorte são {"filiacaoAplicabilidade":"APLICABILIDADE_INDETERMINADA","avaliacaoItens":"ITEM_APLICAVEL_COM_DEFICIENCIA_DOCUMENTADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
