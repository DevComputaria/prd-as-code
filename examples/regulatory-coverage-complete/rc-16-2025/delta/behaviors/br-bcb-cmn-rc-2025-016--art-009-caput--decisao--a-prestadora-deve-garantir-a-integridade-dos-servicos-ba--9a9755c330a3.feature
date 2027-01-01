# language: pt
@requirement_REQ-RC16-art-9-caput-integrity-QUALITY @rule_BR-RC16-art-9-caput-integrity
Funcionalidade: A prestadora deve garantir a integridade dos serviços BaaS abrangidos.

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-integridade-registrado-evidencia-integridade-da--461c2a0d3116
  Cenário: criterio_integridade_registrado / evidencia_integridade_dados_revisada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_integridade_registrado","evidencia":"evidencia_integridade_dados_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-integridade-registrado-alteracao-indevida-confi--5db4428c478c
  Cenário: criterio_integridade_registrado / alteracao_indevida_confirmada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_integridade_registrado","evidencia":"alteracao_indevida_confirmada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-integridade-registrado-integridade-nao-avaliada--c0fb832f3fff
  Cenário: criterio_integridade_registrado / integridade_nao_avaliada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_integridade_registrado","evidencia":"integridade_nao_avaliada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-de-outra-dimensao-evidencia-integridade-dados-r--52a9bef30166
  Cenário: criterio_de_outra_dimensao / evidencia_integridade_dados_revisada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_de_outra_dimensao","evidencia":"evidencia_integridade_dados_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-de-outra-dimensao-alteracao-indevida-confirmada--4b8e1fcf6d79
  Cenário: criterio_de_outra_dimensao / alteracao_indevida_confirmada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_de_outra_dimensao","evidencia":"alteracao_indevida_confirmada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-de-outra-dimensao-integridade-nao-avaliada--e2f493f1ef27
  Cenário: criterio_de_outra_dimensao / integridade_nao_avaliada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_de_outra_dimensao","evidencia":"integridade_nao_avaliada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-nao-revisado-evidencia-integridade-dados-revisa--9bffd7f3d2d4
  Cenário: criterio_nao_revisado / evidencia_integridade_dados_revisada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_nao_revisado","evidencia":"evidencia_integridade_dados_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-nao-revisado-alteracao-indevida-confirmada--203d68a3d7d1
  Cenário: criterio_nao_revisado / alteracao_indevida_confirmada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_nao_revisado","evidencia":"alteracao_indevida_confirmada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-nao-revisado-integridade-nao-avaliada--7892d3e2ff6e
  Cenário: criterio_nao_revisado / integridade_nao_avaliada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_nao_revisado","evidencia":"integridade_nao_avaliada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
