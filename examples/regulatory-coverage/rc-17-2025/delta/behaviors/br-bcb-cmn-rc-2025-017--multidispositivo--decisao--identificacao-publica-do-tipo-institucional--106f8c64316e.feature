# language: pt
@requirement_REQ-RC17-R07 @rule_BR-RC17-R07 @rule_BR-RC17-art-4-caput-base
Funcionalidade: Identificação pública do tipo institucional

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--peca-e-tipo-com-avaliacao-favoravel--95a4ba3f488b
  Cenário: Peça e tipo com avaliação favorável
    Dado que os fatos documentados do recorte são {"pecaAutorizacao":"VERSAO_E_AUTORIZACAO_PRESENTES","revisaoTipo":"TIPO_RECONHECIVEL"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--revisao-indica-tipo-nao-reconhecivel--ee114c5b69a3
  Cenário: Revisão indica tipo não reconhecível
    Dado que os fatos documentados do recorte são {"pecaAutorizacao":"VERSAO_E_AUTORIZACAO_PRESENTES","revisaoTipo":"TIPO_NAO_RECONHECIVEL"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--peca-sem-avaliacao-humana--291982e9741f
  Cenário: Peça sem avaliação humana
    Dado que os fatos documentados do recorte são {"pecaAutorizacao":"VERSAO_E_AUTORIZACAO_PRESENTES","revisaoTipo":"SEM_REVISAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--autorizacao-ausente--b678b911c129
  Cenário: Autorização ausente
    Dado que os fatos documentados do recorte são {"pecaAutorizacao":"AUTORIZACAO_AUSENTE","revisaoTipo":"TIPO_RECONHECIVEL"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--canal-nao-avaliado--64938affa829
  Cenário: Canal não avaliado
    Dado que os fatos documentados do recorte são {"pecaAutorizacao":"CANAL_NAO_AVALIADO","revisaoTipo":"TIPO_RECONHECIVEL"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
