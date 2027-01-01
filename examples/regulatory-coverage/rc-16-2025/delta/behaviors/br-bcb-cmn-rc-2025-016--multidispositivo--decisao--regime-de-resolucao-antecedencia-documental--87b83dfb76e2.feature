# language: pt
@requirement_REQ-RC16-R47 @rule_BR-RC16-R47 @rule_BR-RC16-art-8-par-6-inc-I-al-a-base @rule_BR-RC16-art-8-par-6-inc-I-al-b-base @rule_BR-RC16-art-8-par-6-inc-I-al-b-item-1-base @rule_BR-RC16-art-8-par-6-inc-I-al-b-item-2-base
Funcionalidade: Regime de resolução: antecedência documental

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--prazo-minimo-documentado-e-clausula-de-extensao-prevista--a863519800d0
  Cenário: Prazo mínimo documentado e cláusula de extensão prevista
    Dado que os fatos documentados do recorte são {"antecedencia":"PELO_MENOS_30D","extensao":"PREVISTA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--notificacao-com-antecedencia-menor-que-30-dias--5a1bacd6bbb5
  Cenário: Notificação com antecedência menor que 30 dias
    Dado que os fatos documentados do recorte são {"antecedencia":"MENOR_30D","extensao":"PREVISTA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--clausula-exclui-extensao-solicitada--93c6b161617b
  Cenário: Cláusula exclui extensão solicitada
    Dado que os fatos documentados do recorte são {"antecedencia":"PELO_MENOS_30D","extensao":"EXPLICITAMENTE_AFASTADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--antecedencia-nao-demonstrada--2a13362b6241
  Cenário: Antecedência não demonstrada
    Dado que os fatos documentados do recorte são {"antecedencia":"NAO_DEMONSTRADA","extensao":"PREVISTA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--previsao-de-extensao-nao-localizada--77df006ad089
  Cenário: Previsão de extensão não localizada
    Dado que os fatos documentados do recorte são {"antecedencia":"PELO_MENOS_30D","extensao":"NAO_LOCALIZADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
