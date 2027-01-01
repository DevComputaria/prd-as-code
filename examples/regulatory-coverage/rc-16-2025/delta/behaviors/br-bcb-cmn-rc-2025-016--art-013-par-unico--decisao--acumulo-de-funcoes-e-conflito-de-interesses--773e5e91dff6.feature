# language: pt
@requirement_REQ-RC16-R58 @rule_BR-RC16-R58 @rule_BR-RC16-art-13-par-unico-base
Funcionalidade: Acúmulo de funções e conflito de interesses

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-013-par-unico--cenario--acumulo-com-analise-documentada-sem-conflito--4064300e178c
  Cenário: Acúmulo com análise documentada sem conflito
    Dado que os fatos documentados do recorte são {"acumulo":"EXISTE","avaliacao":"SEM_CONFLITO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-013-par-unico--cenario--acumulo-com-conflito-identificado--4e526a4c4636
  Cenário: Acúmulo com conflito identificado
    Dado que os fatos documentados do recorte são {"acumulo":"EXISTE","avaliacao":"CONFLITO_IDENTIFICADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-013-par-unico--cenario--acumulo-sem-avaliacao--22062df3aadc
  Cenário: Acúmulo sem avaliação
    Dado que os fatos documentados do recorte são {"acumulo":"EXISTE","avaliacao":"NAO_REALIZADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-013-par-unico--cenario--acumulo-nao-existe-conforme-registro--cd1292a5724e
  Cenário: Acúmulo não existe conforme registro
    Dado que os fatos documentados do recorte são {"acumulo":"NAO_EXISTE","avaliacao":"NAO_REALIZADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-013-par-unico--cenario--inexistencia-de-acumulo-com-avaliacao-sem-conflito--abd3027165dd
  Cenário: Inexistência de acúmulo com avaliação sem conflito
    Dado que os fatos documentados do recorte são {"acumulo":"NAO_EXISTE","avaliacao":"SEM_CONFLITO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-013-par-unico--cenario--inexistencia-informada-contradiz-conflito-registrado--b33e9de7bc14
  Cenário: Inexistência informada contradiz conflito registrado
    Dado que os fatos documentados do recorte são {"acumulo":"NAO_EXISTE","avaliacao":"CONFLITO_IDENTIFICADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-013-par-unico--cenario--nao-se-conhece-acumulo--bc7804470d52
  Cenário: Não se conhece acúmulo
    Dado que os fatos documentados do recorte são {"acumulo":"INDETERMINADO","avaliacao":"NAO_REALIZADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
