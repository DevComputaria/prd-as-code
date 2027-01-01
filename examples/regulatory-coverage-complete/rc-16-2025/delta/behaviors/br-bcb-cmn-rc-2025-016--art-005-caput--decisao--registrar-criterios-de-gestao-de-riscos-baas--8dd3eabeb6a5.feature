# language: pt
@requirement_REQ-RC16-R22 @rule_BR-RC16-R22 @rule_BR-RC16-art-5-caput-base
Funcionalidade: Registrar critérios de gestão de riscos BaaS

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-caput--cenario--versao-e-vigencia-registradas-regra-baas-localizada--750e6cf6849e
  Cenário: versao_e_vigencia_registradas / regra_baas_localizada
    Dado que os fatos documentados do recorte são {"documento":"versao_e_vigencia_registradas","criterio":"regra_baas_localizada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-caput--cenario--versao-e-vigencia-registradas-regra-baas-confirmadamente--7e183eeae80f
  Cenário: versao_e_vigencia_registradas / regra_baas_confirmadamente_ausente
    Dado que os fatos documentados do recorte são {"documento":"versao_e_vigencia_registradas","criterio":"regra_baas_confirmadamente_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-caput--cenario--versao-e-vigencia-registradas-conteudo-nao-revisado--06a486405bd1
  Cenário: versao_e_vigencia_registradas / conteudo_nao_revisado
    Dado que os fatos documentados do recorte são {"documento":"versao_e_vigencia_registradas","criterio":"conteudo_nao_revisado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-caput--cenario--versao-diverge-vigencia-regra-baas-localizada--f3ac9f29334d
  Cenário: versao_diverge_vigencia / regra_baas_localizada
    Dado que os fatos documentados do recorte são {"documento":"versao_diverge_vigencia","criterio":"regra_baas_localizada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-caput--cenario--versao-diverge-vigencia-regra-baas-confirmadamente-ausen--80ed4209df31
  Cenário: versao_diverge_vigencia / regra_baas_confirmadamente_ausente
    Dado que os fatos documentados do recorte são {"documento":"versao_diverge_vigencia","criterio":"regra_baas_confirmadamente_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-caput--cenario--versao-diverge-vigencia-conteudo-nao-revisado--9a99861ece27
  Cenário: versao_diverge_vigencia / conteudo_nao_revisado
    Dado que os fatos documentados do recorte são {"documento":"versao_diverge_vigencia","criterio":"conteudo_nao_revisado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-caput--cenario--dados-documentais-ausentes-regra-baas-localizada--af1af884b688
  Cenário: dados_documentais_ausentes / regra_baas_localizada
    Dado que os fatos documentados do recorte são {"documento":"dados_documentais_ausentes","criterio":"regra_baas_localizada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-caput--cenario--dados-documentais-ausentes-regra-baas-confirmadamente-au--3c100123eaa0
  Cenário: dados_documentais_ausentes / regra_baas_confirmadamente_ausente
    Dado que os fatos documentados do recorte são {"documento":"dados_documentais_ausentes","criterio":"regra_baas_confirmadamente_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-caput--cenario--dados-documentais-ausentes-conteudo-nao-revisado--fd94775159cd
  Cenário: dados_documentais_ausentes / conteudo_nao_revisado
    Dado que os fatos documentados do recorte são {"documento":"dados_documentais_ausentes","criterio":"conteudo_nao_revisado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
