# language: pt
@requirement_REQ-RC17-R02 @rule_BR-RC17-R02 @rule_BR-RC17-art-2-caput-base
Funcionalidade: Correspondência documental do nome empresarial

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-002-caput--cenario--correspondencia-da-versao-revisada--0596cc538ae1
  Cenário: Correspondência da versão revisada
    Dado que os fatos documentados do recorte são {"versaoEReferencia":"NOME_E_AUTORIZACAO_REFERENCIADOS","comparacaoNome":"CORRESPONDENCIA_DOCUMENTADA_COM_RESPONSAVEL"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-002-caput--cenario--divergencia-explicitamente-identificada--b7076439082f
  Cenário: Divergência explicitamente identificada
    Dado que os fatos documentados do recorte são {"versaoEReferencia":"NOME_E_AUTORIZACAO_REFERENCIADOS","comparacaoNome":"DIVERGENCIA_DOCUMENTADA_COM_RESPONSAVEL"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-002-caput--cenario--termo-ambiguo-ou-revisao-sem-responsavel--ae31eb335e21
  Cenário: Termo ambíguo ou revisão sem responsável
    Dado que os fatos documentados do recorte são {"versaoEReferencia":"NOME_E_AUTORIZACAO_REFERENCIADOS","comparacaoNome":"AMBIGUIDADE_OU_JUSTIFICATIVA_AUSENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-002-caput--cenario--autorizacao-ausente-apesar-de-alegacao-de-correspondenci--88e11bb0effb
  Cenário: Autorização ausente apesar de alegação de correspondência
    Dado que os fatos documentados do recorte são {"versaoEReferencia":"AUTORIZACAO_AUSENTE","comparacaoNome":"CORRESPONDENCIA_DOCUMENTADA_COM_RESPONSAVEL"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-002-caput--cenario--versao-indeterminada-apesar-de-indicacao-de-divergencia--b8257cfd5e7c
  Cenário: Versão indeterminada apesar de indicação de divergência
    Dado que os fatos documentados do recorte são {"versaoEReferencia":"VERSAO_NAO_IDENTIFICADA","comparacaoNome":"DIVERGENCIA_DOCUMENTADA_COM_RESPONSAVEL"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
