# language: pt
@requirement_REQ-RC16-R69 @rule_BR-RC16-R69 @rule_BR-RC16-art-18-caput-base @rule_BR-RC16-art-18-inc-I-base @rule_BR-RC16-art-18-inc-II-base
Funcionalidade: Monitorar qualidade da atuação da tomadora

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--definicao-servico-periodo-criterio-observacao-e-reclamac--999bc43440a3
  Cenário: definicao_servico_periodo_criterio / observacao_e_reclamacoes_quando_pertinentes
    Dado que os fatos documentados do recorte são {"indicador":"definicao_servico_periodo_criterio","observacao":"observacao_e_reclamacoes_quando_pertinentes"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--definicao-servico-periodo-criterio-dado-ausente-marcado--9cd7c8fed64f
  Cenário: definicao_servico_periodo_criterio / dado_ausente_marcado_sucesso
    Dado que os fatos documentados do recorte são {"indicador":"definicao_servico_periodo_criterio","observacao":"dado_ausente_marcado_sucesso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--definicao-servico-periodo-criterio-observacao-nao-dispon--a87c261912f0
  Cenário: definicao_servico_periodo_criterio / observacao_nao_disponivel
    Dado que os fatos documentados do recorte são {"indicador":"definicao_servico_periodo_criterio","observacao":"observacao_nao_disponivel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--indicador-associado-servico-errado-observacao-e-reclamac--d76ea3a7179d
  Cenário: indicador_associado_servico_errado / observacao_e_reclamacoes_quando_pertinentes
    Dado que os fatos documentados do recorte são {"indicador":"indicador_associado_servico_errado","observacao":"observacao_e_reclamacoes_quando_pertinentes"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--indicador-associado-servico-errado-dado-ausente-marcado--758d635cd83a
  Cenário: indicador_associado_servico_errado / dado_ausente_marcado_sucesso
    Dado que os fatos documentados do recorte são {"indicador":"indicador_associado_servico_errado","observacao":"dado_ausente_marcado_sucesso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--indicador-associado-servico-errado-observacao-nao-dispon--4dbee3b9a5de
  Cenário: indicador_associado_servico_errado / observacao_nao_disponivel
    Dado que os fatos documentados do recorte são {"indicador":"indicador_associado_servico_errado","observacao":"observacao_nao_disponivel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--criterio-nao-revisado-observacao-e-reclamacoes-quando-pe--74b51b87beb5
  Cenário: criterio_nao_revisado / observacao_e_reclamacoes_quando_pertinentes
    Dado que os fatos documentados do recorte são {"indicador":"criterio_nao_revisado","observacao":"observacao_e_reclamacoes_quando_pertinentes"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--criterio-nao-revisado-dado-ausente-marcado-sucesso--7ccdb27619ff
  Cenário: criterio_nao_revisado / dado_ausente_marcado_sucesso
    Dado que os fatos documentados do recorte são {"indicador":"criterio_nao_revisado","observacao":"dado_ausente_marcado_sucesso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--criterio-nao-revisado-observacao-nao-disponivel--fa1ba5dffd49
  Cenário: criterio_nao_revisado / observacao_nao_disponivel
    Dado que os fatos documentados do recorte são {"indicador":"criterio_nao_revisado","observacao":"observacao_nao_disponivel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
