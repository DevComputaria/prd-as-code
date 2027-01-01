# language: pt
@requirement_REQ-RC16-R44 @rule_BR-RC16-R44 @rule_BR-RC16-art-8-par-3-base
Funcionalidade: Preservar possibilidade de portabilidade do crédito

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-003--cenario--protocolo-andamento-resultado-sem-obstaculo-baas-registr--9f219d56a1d8
  Cenário: protocolo_andamento_resultado / sem_obstaculo_baas_registrado
    Dado que os fatos documentados do recorte são {"pedido":"protocolo_andamento_resultado","obstaculo":"sem_obstaculo_baas_registrado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-003--cenario--protocolo-andamento-resultado-obstaculo-baas-registrado--ab53d228109f
  Cenário: protocolo_andamento_resultado / obstaculo_baas_registrado
    Dado que os fatos documentados do recorte são {"pedido":"protocolo_andamento_resultado","obstaculo":"obstaculo_baas_registrado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-003--cenario--protocolo-andamento-resultado-causa-obstaculo-incerta--9b2842bfdbdc
  Cenário: protocolo_andamento_resultado / causa_obstaculo_incerta
    Dado que os fatos documentados do recorte são {"pedido":"protocolo_andamento_resultado","obstaculo":"causa_obstaculo_incerta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-003--cenario--pedido-associado-credito-errado-sem-obstaculo-baas-regis--e9256738941e
  Cenário: pedido_associado_credito_errado / sem_obstaculo_baas_registrado
    Dado que os fatos documentados do recorte são {"pedido":"pedido_associado_credito_errado","obstaculo":"sem_obstaculo_baas_registrado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-003--cenario--pedido-associado-credito-errado-obstaculo-baas-registrad--6e338c0a413b
  Cenário: pedido_associado_credito_errado / obstaculo_baas_registrado
    Dado que os fatos documentados do recorte são {"pedido":"pedido_associado_credito_errado","obstaculo":"obstaculo_baas_registrado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-003--cenario--pedido-associado-credito-errado-causa-obstaculo-incerta--0635b7ec5899
  Cenário: pedido_associado_credito_errado / causa_obstaculo_incerta
    Dado que os fatos documentados do recorte são {"pedido":"pedido_associado_credito_errado","obstaculo":"causa_obstaculo_incerta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-003--cenario--historico-incompleto-sem-obstaculo-baas-registrado--d7dc7bd63bbe
  Cenário: historico_incompleto / sem_obstaculo_baas_registrado
    Dado que os fatos documentados do recorte são {"pedido":"historico_incompleto","obstaculo":"sem_obstaculo_baas_registrado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-003--cenario--historico-incompleto-obstaculo-baas-registrado--481499f22d95
  Cenário: historico_incompleto / obstaculo_baas_registrado
    Dado que os fatos documentados do recorte são {"pedido":"historico_incompleto","obstaculo":"obstaculo_baas_registrado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-003--cenario--historico-incompleto-causa-obstaculo-incerta--e41d8deac26e
  Cenário: historico_incompleto / causa_obstaculo_incerta
    Dado que os fatos documentados do recorte são {"pedido":"historico_incompleto","obstaculo":"causa_obstaculo_incerta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
