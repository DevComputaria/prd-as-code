# language: pt
@requirement_REQ-RC16-R39 @rule_BR-RC16-R39 @rule_BR-RC16-art-7-par-5-base
Funcionalidade: Evidência da alternativa de diligência escolhida

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-005--cenario--certificacao-escolhida-e-escopo-identificado--98ed311abf03
  Cenário: Certificação escolhida e escopo identificado
    Dado que os fatos documentados do recorte são {"escolha":"CERTIFICACAO","evidencia":"ESCOPO_IDENTIFICADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-005--cenario--auditoria-escolhida-e-escopo-identificado--236fca3d1242
  Cenário: Auditoria escolhida e escopo identificado
    Dado que os fatos documentados do recorte são {"escolha":"AUDITORIA","evidencia":"ESCOPO_IDENTIFICADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-005--cenario--certificacao-de-escopo-divergente--1d730761665e
  Cenário: Certificação de escopo divergente
    Dado que os fatos documentados do recorte são {"escolha":"CERTIFICACAO","evidencia":"DIVERGENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-005--cenario--auditoria-de-escopo-divergente--00c494b78ee5
  Cenário: Auditoria de escopo divergente
    Dado que os fatos documentados do recorte são {"escolha":"AUDITORIA","evidencia":"DIVERGENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-005--cenario--escolha-nao-documentada--519f08ab93cf
  Cenário: Escolha não documentada
    Dado que os fatos documentados do recorte são {"escolha":"NAO_DOCUMENTADA","evidencia":"AUSENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-005--cenario--certificacao-sem-evidencia--ee8116bd60bb
  Cenário: Certificação sem evidência
    Dado que os fatos documentados do recorte são {"escolha":"CERTIFICACAO","evidencia":"AUSENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-005--cenario--auditoria-sem-evidencia--1f2b20320237
  Cenário: Auditoria sem evidência
    Dado que os fatos documentados do recorte são {"escolha":"AUDITORIA","evidencia":"AUSENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
