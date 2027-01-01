# language: pt
@requirement_REQ-RC16-art-9-caput-confidentiality-QUALITY @rule_BR-RC16-art-9-caput-confidentiality
Funcionalidade: A prestadora deve garantir o sigilo dos serviços BaaS abrangidos.

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-sigilo-registrado-evidencia-protecao-sigilo-rev--abe2ad3f48f6
  Cenário: criterio_sigilo_registrado / evidencia_protecao_sigilo_revisada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_sigilo_registrado","evidencia":"evidencia_protecao_sigilo_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-sigilo-registrado-exposicao-indevida-confirmada--86e6043624ca
  Cenário: criterio_sigilo_registrado / exposicao_indevida_confirmada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_sigilo_registrado","evidencia":"exposicao_indevida_confirmada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-sigilo-registrado-sigilo-nao-avaliado--bca4d8958b0a
  Cenário: criterio_sigilo_registrado / sigilo_nao_avaliado
    Dado que os fatos documentados do recorte são {"criterio":"criterio_sigilo_registrado","evidencia":"sigilo_nao_avaliado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-de-outra-dimensao-evidencia-protecao-sigilo-rev--876121777140
  Cenário: criterio_de_outra_dimensao / evidencia_protecao_sigilo_revisada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_de_outra_dimensao","evidencia":"evidencia_protecao_sigilo_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-de-outra-dimensao-exposicao-indevida-confirmada--9efbfb17b11d
  Cenário: criterio_de_outra_dimensao / exposicao_indevida_confirmada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_de_outra_dimensao","evidencia":"exposicao_indevida_confirmada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-de-outra-dimensao-sigilo-nao-avaliado--421e72aa0e31
  Cenário: criterio_de_outra_dimensao / sigilo_nao_avaliado
    Dado que os fatos documentados do recorte são {"criterio":"criterio_de_outra_dimensao","evidencia":"sigilo_nao_avaliado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-nao-revisado-evidencia-protecao-sigilo-revisada--62436e41a6a3
  Cenário: criterio_nao_revisado / evidencia_protecao_sigilo_revisada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_nao_revisado","evidencia":"evidencia_protecao_sigilo_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-nao-revisado-exposicao-indevida-confirmada--97649084a37e
  Cenário: criterio_nao_revisado / exposicao_indevida_confirmada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_nao_revisado","evidencia":"exposicao_indevida_confirmada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-nao-revisado-sigilo-nao-avaliado--9c50a154dd34
  Cenário: criterio_nao_revisado / sigilo_nao_avaliado
    Dado que os fatos documentados do recorte são {"criterio":"criterio_nao_revisado","evidencia":"sigilo_nao_avaliado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
