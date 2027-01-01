# language: pt
@requirement_REQ-RC16-R60 @rule_BR-RC16-R60 @rule_BR-RC16-art-14-inc-II-base
Funcionalidade: Avaliar qualidade e tempestividade de informação

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-ii--cenario--fonte-destino-entrega-registrados-criterio-revisado-sem--c721a12aa584
  Cenário: fonte_destino_entrega_registrados / criterio_revisado_sem_falha_registrada
    Dado que os fatos documentados do recorte são {"fluxo":"fonte_destino_entrega_registrados","avaliacao":"criterio_revisado_sem_falha_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-ii--cenario--fonte-destino-entrega-registrados-atraso-ou-falha-regist--99b3b2f74412
  Cenário: fonte_destino_entrega_registrados / atraso_ou_falha_registrada
    Dado que os fatos documentados do recorte são {"fluxo":"fonte_destino_entrega_registrados","avaliacao":"atraso_ou_falha_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-ii--cenario--fonte-destino-entrega-registrados-criterio-ou-medicao-au--9de7a569bcf8
  Cenário: fonte_destino_entrega_registrados / criterio_ou_medicao_ausente
    Dado que os fatos documentados do recorte são {"fluxo":"fonte_destino_entrega_registrados","avaliacao":"criterio_ou_medicao_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-ii--cenario--destino-incorreto-observado-criterio-revisado-sem-falha--03a7268be121
  Cenário: destino_incorreto_observado / criterio_revisado_sem_falha_registrada
    Dado que os fatos documentados do recorte são {"fluxo":"destino_incorreto_observado","avaliacao":"criterio_revisado_sem_falha_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-ii--cenario--destino-incorreto-observado-atraso-ou-falha-registrada--e32cef266115
  Cenário: destino_incorreto_observado / atraso_ou_falha_registrada
    Dado que os fatos documentados do recorte são {"fluxo":"destino_incorreto_observado","avaliacao":"atraso_ou_falha_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-ii--cenario--destino-incorreto-observado-criterio-ou-medicao-ausente--ea8438f5bee1
  Cenário: destino_incorreto_observado / criterio_ou_medicao_ausente
    Dado que os fatos documentados do recorte são {"fluxo":"destino_incorreto_observado","avaliacao":"criterio_ou_medicao_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-ii--cenario--entrega-nao-documentada-criterio-revisado-sem-falha-regi--c9252ef9d09d
  Cenário: entrega_nao_documentada / criterio_revisado_sem_falha_registrada
    Dado que os fatos documentados do recorte são {"fluxo":"entrega_nao_documentada","avaliacao":"criterio_revisado_sem_falha_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-ii--cenario--entrega-nao-documentada-atraso-ou-falha-registrada--ff3dcd56ce5f
  Cenário: entrega_nao_documentada / atraso_ou_falha_registrada
    Dado que os fatos documentados do recorte são {"fluxo":"entrega_nao_documentada","avaliacao":"atraso_ou_falha_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-ii--cenario--entrega-nao-documentada-criterio-ou-medicao-ausente--547d569a460d
  Cenário: entrega_nao_documentada / criterio_ou_medicao_ausente
    Dado que os fatos documentados do recorte são {"fluxo":"entrega_nao_documentada","avaliacao":"criterio_ou_medicao_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
