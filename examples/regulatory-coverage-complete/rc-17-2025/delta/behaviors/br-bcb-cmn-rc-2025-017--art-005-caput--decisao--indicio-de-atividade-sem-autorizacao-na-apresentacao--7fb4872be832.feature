# language: pt
@requirement_REQ-RC17-R08 @rule_BR-RC17-R08 @rule_BR-RC17-art-5-caput-base
Funcionalidade: Indício de atividade sem autorização na apresentação

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-caput--cenario--recorte-documentado-sem-indicio-na-peca--2eb70f01ef0f
  Cenário: Recorte documentado sem indício na peça
    Dado que os fatos documentados do recorte são {"referenciaApresentacao":"TERMO_CONTEXTO_E_AUTORIZACOES_IDENTIFICADOS","achadoTermo":"SEM_INDICIO_DOCUMENTADO_E_EXCECAO_REGISTRADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-caput--cenario--indicio-explicito-exige-revisao-e-exame-da-excecao--670b0512150b
  Cenário: Indício explícito exige revisão e exame da exceção
    Dado que os fatos documentados do recorte são {"referenciaApresentacao":"TERMO_CONTEXTO_E_AUTORIZACOES_IDENTIFICADOS","achadoTermo":"INDICIO_ATIVIDADE_NAO_AUTORIZADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-caput--cenario--sugestao-ou-excecao-ainda-indefinida--a233ac3594e7
  Cenário: Sugestão ou exceção ainda indefinida
    Dado que os fatos documentados do recorte são {"referenciaApresentacao":"TERMO_CONTEXTO_E_AUTORIZACOES_IDENTIFICADOS","achadoTermo":"SUGESTAO_OU_EXCECAO_INDETERMINADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-caput--cenario--escopo-do-canal-desconhecido--9036e8fc5947
  Cenário: Escopo do canal desconhecido
    Dado que os fatos documentados do recorte são {"referenciaApresentacao":"CANAL_SEM_ESCOPO","achadoTermo":"SEM_INDICIO_DOCUMENTADO_E_EXCECAO_REGISTRADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-caput--cenario--autorizacao-indeterminada-e-indicio-nao-conclusivo--98ac376ef314
  Cenário: Autorização indeterminada e indício não conclusivo
    Dado que os fatos documentados do recorte são {"referenciaApresentacao":"AUTORIZACAO_INDETERMINADA","achadoTermo":"INDICIO_ATIVIDADE_NAO_AUTORIZADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
