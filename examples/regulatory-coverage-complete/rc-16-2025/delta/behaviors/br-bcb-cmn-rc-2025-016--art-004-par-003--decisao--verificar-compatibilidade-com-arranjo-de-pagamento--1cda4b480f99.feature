# language: pt
@requirement_REQ-RC16-R17 @rule_BR-RC16-R17 @rule_BR-RC16-art-4-par-3-base
Funcionalidade: Verificar compatibilidade com arranjo de pagamento

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-par-003--cenario--versoes-arranjo-e-servico-evidencia-compatibilidade-regi--f6b0f377b42a
  Cenário: versoes_arranjo_e_servico / evidencia_compatibilidade_registrada
    Dado que os fatos documentados do recorte são {"normas":"versoes_arranjo_e_servico","revisao_transacao":"evidencia_compatibilidade_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-par-003--cenario--versoes-arranjo-e-servico-incompatibilidade-registrada--db3e76b6d59d
  Cenário: versoes_arranjo_e_servico / incompatibilidade_registrada
    Dado que os fatos documentados do recorte são {"normas":"versoes_arranjo_e_servico","revisao_transacao":"incompatibilidade_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-par-003--cenario--versoes-arranjo-e-servico-criterio-nao-resolvido--3cd26581344a
  Cenário: versoes_arranjo_e_servico / criterio_nao_resolvido
    Dado que os fatos documentados do recorte são {"normas":"versoes_arranjo_e_servico","revisao_transacao":"criterio_nao_resolvido"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-par-003--cenario--versao-incompativel-confirmada-evidencia-compatibilidade--0fb071edb59e
  Cenário: versao_incompativel_confirmada / evidencia_compatibilidade_registrada
    Dado que os fatos documentados do recorte são {"normas":"versao_incompativel_confirmada","revisao_transacao":"evidencia_compatibilidade_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-par-003--cenario--versao-incompativel-confirmada-incompatibilidade-registr--28d8edc4e58f
  Cenário: versao_incompativel_confirmada / incompatibilidade_registrada
    Dado que os fatos documentados do recorte são {"normas":"versao_incompativel_confirmada","revisao_transacao":"incompatibilidade_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-par-003--cenario--versao-incompativel-confirmada-criterio-nao-resolvido--b597c2a263c0
  Cenário: versao_incompativel_confirmada / criterio_nao_resolvido
    Dado que os fatos documentados do recorte são {"normas":"versao_incompativel_confirmada","revisao_transacao":"criterio_nao_resolvido"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-par-003--cenario--versoes-incompletas-evidencia-compatibilidade-registrada--11c3bd0bc175
  Cenário: versoes_incompletas / evidencia_compatibilidade_registrada
    Dado que os fatos documentados do recorte são {"normas":"versoes_incompletas","revisao_transacao":"evidencia_compatibilidade_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-par-003--cenario--versoes-incompletas-incompatibilidade-registrada--ea9099220ce5
  Cenário: versoes_incompletas / incompatibilidade_registrada
    Dado que os fatos documentados do recorte são {"normas":"versoes_incompletas","revisao_transacao":"incompatibilidade_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-par-003--cenario--versoes-incompletas-criterio-nao-resolvido--fa5be712ba6d
  Cenário: versoes_incompletas / criterio_nao_resolvido
    Dado que os fatos documentados do recorte são {"normas":"versoes_incompletas","revisao_transacao":"criterio_nao_resolvido"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
