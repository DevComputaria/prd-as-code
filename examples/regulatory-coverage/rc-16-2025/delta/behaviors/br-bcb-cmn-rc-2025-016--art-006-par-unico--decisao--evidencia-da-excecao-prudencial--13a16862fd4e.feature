# language: pt
@requirement_REQ-RC16-R31 @rule_BR-RC16-R31
Funcionalidade: Evidência da exceção prudencial

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-par-unico--cenario--excecao-no-recorte-com-duas-condicoes-comprovadas--7adbded4e87b
  Cenário: Exceção no recorte com duas condições comprovadas
    Dado que os fatos documentados do recorte são {"inciso":"II_A_V","condicao":"AUTORIZADA_MESMO_CONGLOMERADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-par-unico--cenario--tentativa-de-aplicar-excecao-a-outro-inciso--4d6de10fca2f
  Cenário: Tentativa de aplicar exceção a outro inciso
    Dado que os fatos documentados do recorte são {"inciso":"OUTRO","condicao":"AUTORIZADA_MESMO_CONGLOMERADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-par-unico--cenario--elemento-cumulativo-comprovadamente-ausente--91eb15deafb8
  Cenário: Elemento cumulativo comprovadamente ausente
    Dado que os fatos documentados do recorte são {"inciso":"II_A_V","condicao":"FALTA_UM_ELEMENTO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-par-unico--cenario--inciso-nao-identificado--9d3aa6bbcd64
  Cenário: Inciso não identificado
    Dado que os fatos documentados do recorte são {"inciso":"INDEFINIDO","condicao":"INCERTA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-par-unico--cenario--conglomerado-ou-autorizacao-incertos--99bab20d518b
  Cenário: Conglomerado ou autorização incertos
    Dado que os fatos documentados do recorte são {"inciso":"II_A_V","condicao":"INCERTA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
