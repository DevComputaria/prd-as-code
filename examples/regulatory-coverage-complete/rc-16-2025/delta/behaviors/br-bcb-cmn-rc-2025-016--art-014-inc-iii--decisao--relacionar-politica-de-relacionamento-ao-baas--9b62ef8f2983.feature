# language: pt
@requirement_REQ-RC16-R61 @rule_BR-RC16-R61 @rule_BR-RC16-art-14-inc-III-base
Funcionalidade: Relacionar política de relacionamento ao BaaS

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-iii--cenario--versao-e-criterio-aplicavel-fluxo-referenciado-ao-criter--517f0fa21446
  Cenário: versao_e_criterio_aplicavel / fluxo_referenciado_ao_criterio
    Dado que os fatos documentados do recorte são {"politica":"versao_e_criterio_aplicavel","jornada":"fluxo_referenciado_ao_criterio"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-iii--cenario--versao-e-criterio-aplicavel-divergencia-documentada--f48495a4b9e3
  Cenário: versao_e_criterio_aplicavel / divergencia_documentada
    Dado que os fatos documentados do recorte são {"politica":"versao_e_criterio_aplicavel","jornada":"divergencia_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-iii--cenario--versao-e-criterio-aplicavel-vinculo-nao-avaliado--6c196226d315
  Cenário: versao_e_criterio_aplicavel / vinculo_nao_avaliado
    Dado que os fatos documentados do recorte são {"politica":"versao_e_criterio_aplicavel","jornada":"vinculo_nao_avaliado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-iii--cenario--versao-incorreta-confirmada-fluxo-referenciado-ao-criter--d72f125cbe58
  Cenário: versao_incorreta_confirmada / fluxo_referenciado_ao_criterio
    Dado que os fatos documentados do recorte são {"politica":"versao_incorreta_confirmada","jornada":"fluxo_referenciado_ao_criterio"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-iii--cenario--versao-incorreta-confirmada-divergencia-documentada--06f020bdce09
  Cenário: versao_incorreta_confirmada / divergencia_documentada
    Dado que os fatos documentados do recorte são {"politica":"versao_incorreta_confirmada","jornada":"divergencia_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-iii--cenario--versao-incorreta-confirmada-vinculo-nao-avaliado--2973f7a34e66
  Cenário: versao_incorreta_confirmada / vinculo_nao_avaliado
    Dado que os fatos documentados do recorte são {"politica":"versao_incorreta_confirmada","jornada":"vinculo_nao_avaliado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-iii--cenario--politica-ausente-fluxo-referenciado-ao-criterio--6b665585f749
  Cenário: politica_ausente / fluxo_referenciado_ao_criterio
    Dado que os fatos documentados do recorte são {"politica":"politica_ausente","jornada":"fluxo_referenciado_ao_criterio"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-iii--cenario--politica-ausente-divergencia-documentada--ac6221d06cf7
  Cenário: politica_ausente / divergencia_documentada
    Dado que os fatos documentados do recorte são {"politica":"politica_ausente","jornada":"divergencia_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-iii--cenario--politica-ausente-vinculo-nao-avaliado--143a3a6a68ce
  Cenário: politica_ausente / vinculo_nao_avaliado
    Dado que os fatos documentados do recorte são {"politica":"politica_ausente","jornada":"vinculo_nao_avaliado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
