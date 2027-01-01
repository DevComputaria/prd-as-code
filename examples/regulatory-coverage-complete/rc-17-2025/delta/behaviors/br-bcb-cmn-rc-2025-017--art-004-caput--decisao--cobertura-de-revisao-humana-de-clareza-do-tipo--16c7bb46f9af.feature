# language: pt
@requirement_REQ-RC17-art-4-caput-base-QUALITY @rule_BR-RC17-art-4-caput-base
Funcionalidade: Cobertura de revisão humana de clareza do tipo

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-004-caput--cenario--revisao-humana-da-identificacao-registrada--f7deb2fcfa26
  Cenário: Revisão humana da identificação registrada
    Dado que os fatos documentados do recorte são {"apresentacaoAbrangida":"PECA_ABRANGIDA_IDENTIFICADA","registroRevisaoClareza":"REVISAO_HUMANA_DO_TIPO_REGISTRADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-004-caput--cenario--revisao-indica-deficiencia-na-identificacao--15519964d4db
  Cenário: Revisão indica deficiência na identificação
    Dado que os fatos documentados do recorte são {"apresentacaoAbrangida":"PECA_ABRANGIDA_IDENTIFICADA","registroRevisaoClareza":"REVISAO_HUMANA_COMPROVA_IDENTIFICACAO_DEFICIENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-004-caput--cenario--sem-revisao-humana--3ec15a712c78
  Cenário: Sem revisão humana
    Dado que os fatos documentados do recorte são {"apresentacaoAbrangida":"PECA_ABRANGIDA_IDENTIFICADA","registroRevisaoClareza":"REVISAO_HUMANA_AUSENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-004-caput--cenario--peca-fora-de-escopo-requer-revisao-propria--2f25a29f0a98
  Cenário: Peça fora de escopo requer revisão própria
    Dado que os fatos documentados do recorte são {"apresentacaoAbrangida":"FORA_DO_ESCOPO_DOCUMENTADO","registroRevisaoClareza":"REVISAO_HUMANA_DO_TIPO_REGISTRADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-004-caput--cenario--escopo-indeterminado--3deee5b0ca9d
  Cenário: Escopo indeterminado
    Dado que os fatos documentados do recorte são {"apresentacaoAbrangida":"ESCOPO_INDETERMINADO","registroRevisaoClareza":"REVISAO_HUMANA_COMPROVA_IDENTIFICACAO_DEFICIENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
