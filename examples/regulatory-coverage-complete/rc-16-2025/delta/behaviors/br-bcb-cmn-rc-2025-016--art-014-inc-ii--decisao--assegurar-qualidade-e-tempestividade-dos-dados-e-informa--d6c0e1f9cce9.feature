# language: pt
@requirement_REQ-RC16-art-14-inc-II-base-QUALITY @rule_BR-RC16-art-14-inc-II-base
Funcionalidade: Assegurar qualidade e tempestividade dos dados e informações repassados pela tomadora à prestadora e aos clientes no âmbito dos serviços do art. 4º.

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-ii--cenario--evidencia-qualidade-revisada-evidencia-tempestividade-re--569c8c3a798c
  Cenário: evidencia_qualidade_revisada / evidencia_tempestividade_revisada
    Dado que os fatos documentados do recorte são {"qualidade":"evidencia_qualidade_revisada","tempestividade":"evidencia_tempestividade_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-ii--cenario--evidencia-qualidade-revisada-atraso-documentado--b34c9fe23ca9
  Cenário: evidencia_qualidade_revisada / atraso_documentado
    Dado que os fatos documentados do recorte são {"qualidade":"evidencia_qualidade_revisada","tempestividade":"atraso_documentado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-ii--cenario--evidencia-qualidade-revisada-criterio-ou-medicao-ausente--bcab5ec6e507
  Cenário: evidencia_qualidade_revisada / criterio_ou_medicao_ausente
    Dado que os fatos documentados do recorte são {"qualidade":"evidencia_qualidade_revisada","tempestividade":"criterio_ou_medicao_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-ii--cenario--falha-qualidade-documentada-evidencia-tempestividade-rev--453ef11b27fe
  Cenário: falha_qualidade_documentada / evidencia_tempestividade_revisada
    Dado que os fatos documentados do recorte são {"qualidade":"falha_qualidade_documentada","tempestividade":"evidencia_tempestividade_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-ii--cenario--falha-qualidade-documentada-atraso-documentado--8f794963f159
  Cenário: falha_qualidade_documentada / atraso_documentado
    Dado que os fatos documentados do recorte são {"qualidade":"falha_qualidade_documentada","tempestividade":"atraso_documentado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-ii--cenario--falha-qualidade-documentada-criterio-ou-medicao-ausente--8c97a80d16aa
  Cenário: falha_qualidade_documentada / criterio_ou_medicao_ausente
    Dado que os fatos documentados do recorte são {"qualidade":"falha_qualidade_documentada","tempestividade":"criterio_ou_medicao_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-ii--cenario--qualidade-nao-avaliada-evidencia-tempestividade-revisada--f64729737643
  Cenário: qualidade_nao_avaliada / evidencia_tempestividade_revisada
    Dado que os fatos documentados do recorte são {"qualidade":"qualidade_nao_avaliada","tempestividade":"evidencia_tempestividade_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-ii--cenario--qualidade-nao-avaliada-atraso-documentado--0e6c3a3fcf20
  Cenário: qualidade_nao_avaliada / atraso_documentado
    Dado que os fatos documentados do recorte são {"qualidade":"qualidade_nao_avaliada","tempestividade":"atraso_documentado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-ii--cenario--qualidade-nao-avaliada-criterio-ou-medicao-ausente--20ec92789fbb
  Cenário: qualidade_nao_avaliada / criterio_ou_medicao_ausente
    Dado que os fatos documentados do recorte são {"qualidade":"qualidade_nao_avaliada","tempestividade":"criterio_ou_medicao_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
