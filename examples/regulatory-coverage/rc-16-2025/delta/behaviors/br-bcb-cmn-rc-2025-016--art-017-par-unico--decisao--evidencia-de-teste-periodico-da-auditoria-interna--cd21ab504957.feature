# language: pt
@requirement_REQ-RC16-R68 @rule_BR-RC16-R68 @rule_BR-RC16-art-17-par-unico-base
Funcionalidade: Evidência de teste periódico da auditoria interna

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-017-par-unico--cenario--teste-do-mecanismo-no-periodo-pela-auditoria-interna--b7a1058d8eb1
  Cenário: Teste do mecanismo no período pela auditoria interna
    Dado que os fatos documentados do recorte são {"periodo":"TESTE_NO_PERIODO","autoria":"AUDITORIA_INTERNA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-017-par-unico--cenario--ausencia-confirmada-no-periodo-anual-esperado--0fc7a76f00e7
  Cenário: Ausência confirmada no período anual esperado
    Dado que os fatos documentados do recorte são {"periodo":"AUSENCIA_CONFIRMADA","autoria":"INCERTA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-017-par-unico--cenario--teste-feito-por-outra-area--19b9e58e3374
  Cenário: Teste feito por outra área
    Dado que os fatos documentados do recorte são {"periodo":"TESTE_NO_PERIODO","autoria":"OUTRA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-017-par-unico--cenario--calendario-ou-comprovacao-temporal-indeterminados--dd31605aa411
  Cenário: Calendário ou comprovação temporal indeterminados
    Dado que os fatos documentados do recorte são {"periodo":"INDETERMINADO","autoria":"AUDITORIA_INTERNA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-017-par-unico--cenario--teste-com-autoria-nao-identificada--030bb33150a5
  Cenário: Teste com autoria não identificada
    Dado que os fatos documentados do recorte são {"periodo":"TESTE_NO_PERIODO","autoria":"INCERTA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
