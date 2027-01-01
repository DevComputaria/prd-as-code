# language: pt
@requirement_REQ-RC16-R64 @rule_BR-RC16-R64 @rule_BR-RC16-art-15-par-unico-base
Funcionalidade: Rastreabilidade da informação tarifária

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-015-par-unico--cenario--versao-coincide-e-transmissao-registrada--2a77b8a993cd
  Cenário: Versão coincide e transmissão registrada
    Dado que os fatos documentados do recorte são {"versao":"COINCIDE","transmissao":"REGISTRADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-015-par-unico--cenario--versoes-tarifarias-divergem--aaa39c5bd3c8
  Cenário: Versões tarifárias divergem
    Dado que os fatos documentados do recorte são {"versao":"DIVERGE","transmissao":"REGISTRADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-015-par-unico--cenario--versao-de-origem-nao-demonstrada--3ba28b30d93c
  Cenário: Versão de origem não demonstrada
    Dado que os fatos documentados do recorte são {"versao":"INCERTA","transmissao":"REGISTRADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-015-par-unico--cenario--versao-coincide-mas-transmissao-sem-evidencia--f2fc3aca1534
  Cenário: Versão coincide mas transmissão sem evidência
    Dado que os fatos documentados do recorte são {"versao":"COINCIDE","transmissao":"AUSENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
