# language: pt
@requirement_REQ-RC17-R29 @rule_BR-RC17-R29 @rule_BR-RC17-art-9-par-5-base
Funcionalidade: Rastreabilidade da comunicação inicial ao BCB

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-005--cenario--comunicacao-propria-possui-referencias--bd48da84d267
  Cenário: Comunicação própria possui referências
    Dado que os fatos documentados do recorte são {"condicaoEClassificacao":"ADERENCIA_OU_NOME_EXCLUSIVO_COM_EVIDENCIA","registroComunicacao":"COMPROVANTE_DATA_MARCO_E_FORMA_IDENTIFICADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-005--cenario--comunicacao-posterior-nao-substitui-inicial--c0094277c81d
  Cenário: Comunicação posterior não substitui inicial
    Dado que os fatos documentados do recorte são {"condicaoEClassificacao":"ADERENCIA_OU_NOME_EXCLUSIVO_COM_EVIDENCIA","registroComunicacao":"SO_COMUNICACAO_POSTERIOR_USADA_COMO_INICIAL"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-005--cenario--forma-ou-sobreposicao-incerta--1d8c9637526f
  Cenário: Forma ou sobreposição incerta
    Dado que os fatos documentados do recorte são {"condicaoEClassificacao":"ADERENCIA_OU_NOME_EXCLUSIVO_COM_EVIDENCIA","registroComunicacao":"COMPROVANTE_FORMA_OU_SOBREPOSICAO_INDETERMINADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-005--cenario--condicao-fora-da-hipotese-requer-outra-revisao--0efc9f7fd753
  Cenário: Condição fora da hipótese requer outra revisão
    Dado que os fatos documentados do recorte são {"condicaoEClassificacao":"CONDICAO_DIFERENTE_DOCUMENTADA","registroComunicacao":"COMPROVANTE_DATA_MARCO_E_FORMA_IDENTIFICADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-005--cenario--condicao-nao-determinada--98c061dc7713
  Cenário: Condição não determinada
    Dado que os fatos documentados do recorte são {"condicaoEClassificacao":"CONDICAO_INDETERMINADA","registroComunicacao":"SO_COMUNICACAO_POSTERIOR_USADA_COMO_INICIAL"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
