# language: pt
@requirement_REQ-RC16-R45 @rule_BR-RC16-R45 @rule_BR-RC16-art-8-par-4-base @rule_BR-RC16-art-8-par-4-inc-I-base @rule_BR-RC16-art-8-par-4-inc-II-base
Funcionalidade: Documentar relevância de terceirizações

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--versao-registrada-classificacao-previa-referenciada--d2431541f8f1
  Cenário: versao_registrada / classificacao_previa_referenciada
    Dado que os fatos documentados do recorte são {"criterio":"versao_registrada","classificacao":"classificacao_previa_referenciada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--versao-registrada-classificacao-inexistente-tratada-equi--8fd66a7104f6
  Cenário: versao_registrada / classificacao_inexistente_tratada_equivalente
    Dado que os fatos documentados do recorte são {"criterio":"versao_registrada","classificacao":"classificacao_inexistente_tratada_equivalente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--versao-registrada-relevancia-pendente-ou-sem-classificac--7eb9cb53209c
  Cenário: versao_registrada / relevancia_pendente_ou_sem_classificacao
    Dado que os fatos documentados do recorte são {"criterio":"versao_registrada","classificacao":"relevancia_pendente_ou_sem_classificacao"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--versao-incorreta-confirmada-classificacao-previa-referen--8d67363e0077
  Cenário: versao_incorreta_confirmada / classificacao_previa_referenciada
    Dado que os fatos documentados do recorte são {"criterio":"versao_incorreta_confirmada","classificacao":"classificacao_previa_referenciada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--versao-incorreta-confirmada-classificacao-inexistente-tr--910effba6914
  Cenário: versao_incorreta_confirmada / classificacao_inexistente_tratada_equivalente
    Dado que os fatos documentados do recorte são {"criterio":"versao_incorreta_confirmada","classificacao":"classificacao_inexistente_tratada_equivalente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--versao-incorreta-confirmada-relevancia-pendente-ou-sem-c--d8fbd1c35687
  Cenário: versao_incorreta_confirmada / relevancia_pendente_ou_sem_classificacao
    Dado que os fatos documentados do recorte são {"criterio":"versao_incorreta_confirmada","classificacao":"relevancia_pendente_ou_sem_classificacao"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--criterio-ausente-classificacao-previa-referenciada--00bfa017f70c
  Cenário: criterio_ausente / classificacao_previa_referenciada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_ausente","classificacao":"classificacao_previa_referenciada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--criterio-ausente-classificacao-inexistente-tratada-equiv--d9e6fd9aa479
  Cenário: criterio_ausente / classificacao_inexistente_tratada_equivalente
    Dado que os fatos documentados do recorte são {"criterio":"criterio_ausente","classificacao":"classificacao_inexistente_tratada_equivalente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--criterio-ausente-relevancia-pendente-ou-sem-classificaca--17ce2e1bf0bf
  Cenário: criterio_ausente / relevancia_pendente_ou_sem_classificacao
    Dado que os fatos documentados do recorte são {"criterio":"criterio_ausente","classificacao":"relevancia_pendente_ou_sem_classificacao"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
