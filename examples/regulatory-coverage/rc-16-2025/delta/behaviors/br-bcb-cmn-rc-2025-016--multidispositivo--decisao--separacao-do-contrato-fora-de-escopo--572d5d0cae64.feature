# language: pt
@requirement_REQ-RC16-R20 @rule_BR-RC16-R20
Funcionalidade: Separação do contrato fora de escopo

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--contrato-classificado-baas-e-rotulo-coerente--95452a5e79d3
  Cenário: Contrato classificado BaaS e rótulo coerente
    Dado que os fatos documentados do recorte são {"categoria":"ABRANGIDA","rotulo":"BAAS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--contrato-excluido-separado-em-rotulo-proprio--a2122b4be6c4
  Cenário: Contrato excluído separado em rótulo próprio
    Dado que os fatos documentados do recorte são {"categoria":"EXCLUIDA","rotulo":"OUTRO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--contrato-fora-da-lista-indevidamente-rotulado--0f6e73cc2e61
  Cenário: Contrato fora da lista indevidamente rotulado
    Dado que os fatos documentados do recorte são {"categoria":"EXCLUIDA","rotulo":"BAAS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--servico-inovador-sem-categoria-conclusiva--d372b83f6d5e
  Cenário: Serviço inovador sem categoria conclusiva
    Dado que os fatos documentados do recorte são {"categoria":"INCERTA","rotulo":"BAAS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--rotulo-ausente-para-categoria-confirmada--60c37245e742
  Cenário: Rótulo ausente para categoria confirmada
    Dado que os fatos documentados do recorte são {"categoria":"ABRANGIDA","rotulo":"AUSENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--categoria-abrangida-mas-outro-rotulo-requer-contexto--84a9070e77cf
  Cenário: Categoria abrangida mas outro rótulo requer contexto
    Dado que os fatos documentados do recorte são {"categoria":"ABRANGIDA","rotulo":"OUTRO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--categoria-excluida-sem-rotulo-registrado--d645df4e881b
  Cenário: Categoria excluída sem rótulo registrado
    Dado que os fatos documentados do recorte são {"categoria":"EXCLUIDA","rotulo":"AUSENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
