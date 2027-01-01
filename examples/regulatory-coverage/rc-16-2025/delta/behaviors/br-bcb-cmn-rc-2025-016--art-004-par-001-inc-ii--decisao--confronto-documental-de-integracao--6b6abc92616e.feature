# language: pt
@requirement_REQ-RC16-R15 @rule_BR-RC16-R15 @rule_BR-RC16-art-4-par-1-inc-II-base
Funcionalidade: Confronto documental de integração

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-par-001-inc-ii--cenario--canal-observado-coincide-com-procedimento-versionado--bc520a45664a
  Cenário: Canal observado coincide com procedimento versionado
    Dado que os fatos documentados do recorte são {"procedimento":"VERSAO_IDENTIFICADA","integracao":"CORRESPONDE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-par-001-inc-ii--cenario--integracao-difere-do-procedimento--db35a826c786
  Cenário: Integração difere do procedimento
    Dado que os fatos documentados do recorte são {"procedimento":"VERSAO_IDENTIFICADA","integracao":"DIVERGE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-par-001-inc-ii--cenario--procedimento-nao-localizado--77b44ad10b05
  Cenário: Procedimento não localizado
    Dado que os fatos documentados do recorte são {"procedimento":"AUSENTE","integracao":"NAO_OBSERVADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-par-001-inc-ii--cenario--sem-observacao-da-integracao--da93f2d6a98a
  Cenário: Sem observação da integração
    Dado que os fatos documentados do recorte são {"procedimento":"VERSAO_IDENTIFICADA","integracao":"NAO_OBSERVADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
