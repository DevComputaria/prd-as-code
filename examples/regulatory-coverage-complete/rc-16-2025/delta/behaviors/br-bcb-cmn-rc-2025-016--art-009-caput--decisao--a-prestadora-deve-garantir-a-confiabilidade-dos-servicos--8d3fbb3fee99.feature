# language: pt
@requirement_REQ-RC16-art-9-caput-reliability-QUALITY @rule_BR-RC16-art-9-caput-reliability
Funcionalidade: A prestadora deve garantir a confiabilidade dos serviços prestados no âmbito da RC 16.

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-confiabilidade-registrado-evidencia-falhas-e-re--6fb9d8262eed
  Cenário: criterio_confiabilidade_registrado / evidencia_falhas_e_recuperacao_revisada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_confiabilidade_registrado","evidencia":"evidencia_falhas_e_recuperacao_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-confiabilidade-registrado-falha-confiabilidade--3a479c8f95d5
  Cenário: criterio_confiabilidade_registrado / falha_confiabilidade_registrada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_confiabilidade_registrado","evidencia":"falha_confiabilidade_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-confiabilidade-registrado-resultado-nao-disponi--a43538aaa7b0
  Cenário: criterio_confiabilidade_registrado / resultado_nao_disponivel
    Dado que os fatos documentados do recorte são {"criterio":"criterio_confiabilidade_registrado","evidencia":"resultado_nao_disponivel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-de-outra-dimensao-evidencia-falhas-e-recuperaca--0560c8a73c32
  Cenário: criterio_de_outra_dimensao / evidencia_falhas_e_recuperacao_revisada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_de_outra_dimensao","evidencia":"evidencia_falhas_e_recuperacao_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-de-outra-dimensao-falha-confiabilidade-registra--de984b3136e3
  Cenário: criterio_de_outra_dimensao / falha_confiabilidade_registrada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_de_outra_dimensao","evidencia":"falha_confiabilidade_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-de-outra-dimensao-resultado-nao-disponivel--142649402166
  Cenário: criterio_de_outra_dimensao / resultado_nao_disponivel
    Dado que os fatos documentados do recorte são {"criterio":"criterio_de_outra_dimensao","evidencia":"resultado_nao_disponivel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-nao-revisado-evidencia-falhas-e-recuperacao-rev--d8f3c164e1ff
  Cenário: criterio_nao_revisado / evidencia_falhas_e_recuperacao_revisada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_nao_revisado","evidencia":"evidencia_falhas_e_recuperacao_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-nao-revisado-falha-confiabilidade-registrada--fff7b6691dd9
  Cenário: criterio_nao_revisado / falha_confiabilidade_registrada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_nao_revisado","evidencia":"falha_confiabilidade_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-nao-revisado-resultado-nao-disponivel--e15a1fae132f
  Cenário: criterio_nao_revisado / resultado_nao_disponivel
    Dado que os fatos documentados do recorte são {"criterio":"criterio_nao_revisado","evidencia":"resultado_nao_disponivel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
