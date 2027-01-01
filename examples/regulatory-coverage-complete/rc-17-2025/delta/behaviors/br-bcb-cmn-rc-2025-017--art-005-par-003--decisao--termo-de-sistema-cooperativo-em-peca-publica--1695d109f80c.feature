# language: pt
@requirement_REQ-RC17-R11 @rule_BR-RC17-R11 @rule_BR-RC17-art-5-par-3-base
Funcionalidade: Termo de sistema cooperativo em peça pública

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-par-003--cenario--peca-publica-e-termo-correspondente--16dd4c8ffc80
  Cenário: Peça pública e termo correspondente
    Dado que os fatos documentados do recorte são {"pecaEFiliacao":"PECA_PUBLICA_SISTEMA_FILIACAO_REFERENCIADOS","correspondenciaTermo":"TERMO_CORRESPONDE_SISTEMA_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-par-003--cenario--termo-aponta-sistema-diferente--acfd847e1aea
  Cenário: Termo aponta sistema diferente
    Dado que os fatos documentados do recorte são {"pecaEFiliacao":"PECA_PUBLICA_SISTEMA_FILIACAO_REFERENCIADOS","correspondenciaTermo":"TERMO_APONTA_SISTEMA_DIFERENTE_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-par-003--cenario--termo-inconclusivo--bc80409a6b98
  Cenário: Termo inconclusivo
    Dado que os fatos documentados do recorte são {"pecaEFiliacao":"PECA_PUBLICA_SISTEMA_FILIACAO_REFERENCIADOS","correspondenciaTermo":"CORRESPONDENCIA_INCERTA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-par-003--cenario--apenas-nomenclatura-nao-e-apresentacao-publica--63e1bdcac1de
  Cenário: Apenas nomenclatura não é apresentação pública
    Dado que os fatos documentados do recorte são {"pecaEFiliacao":"SO_NOMENCLATURA_IDENTIFICADA","correspondenciaTermo":"TERMO_CORRESPONDE_SISTEMA_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-005-par-003--cenario--peca-ou-filiacao-ausente--2d628a82ec08
  Cenário: Peça ou filiação ausente
    Dado que os fatos documentados do recorte são {"pecaEFiliacao":"FILIACAO_OU_PECA_AUSENTE","correspondenciaTermo":"TERMO_APONTA_SISTEMA_DIFERENTE_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
