# language: pt
@requirement_REQ-RC16-R34 @rule_BR-RC16-R34 @rule_BR-RC16-art-7-inc-II-base @rule_BR-RC16-art-7-inc-II-al-a-base @rule_BR-RC16-art-7-inc-II-al-b-base @rule_BR-RC16-art-7-inc-II-al-c-base @rule_BR-RC16-art-7-inc-II-al-c-confidentiality @rule_BR-RC16-art-7-inc-II-al-c-integrity @rule_BR-RC16-art-7-inc-II-al-c-availability @rule_BR-RC16-art-7-inc-II-al-c-recovery @rule_BR-RC16-art-7-inc-II-al-d-base @rule_BR-RC16-art-7-inc-II-al-e-base @rule_BR-RC16-art-7-inc-II-al-f-base @rule_BR-RC16-art-7-inc-II-al-g-base @rule_BR-RC16-art-7-inc-II-al-h-base
Funcionalidade: Avaliar capacidade da tomadora

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--avaliacoes-conformidade-e-transferencia-localizadas-aval--099ea9a5fe72
  Cenário: avaliacoes_conformidade_e_transferencia_localizadas / avaliacoes_protecao_dados_e_capacidade_localizadas
    Dado que os fatos documentados do recorte são {"dossie":"avaliacoes_conformidade_e_transferencia_localizadas","capacidade":"avaliacoes_protecao_dados_e_capacidade_localizadas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--avaliacoes-conformidade-e-transferencia-localizadas-aval--4a4d66dd4a50
  Cenário: avaliacoes_conformidade_e_transferencia_localizadas / avaliacao_protecao_ou_capacidade_confirmadamente_ausente
    Dado que os fatos documentados do recorte são {"dossie":"avaliacoes_conformidade_e_transferencia_localizadas","capacidade":"avaliacao_protecao_ou_capacidade_confirmadamente_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--avaliacoes-conformidade-e-transferencia-localizadas-capa--6a4ba3fe2d41
  Cenário: avaliacoes_conformidade_e_transferencia_localizadas / capacidade_nao_verificada
    Dado que os fatos documentados do recorte são {"dossie":"avaliacoes_conformidade_e_transferencia_localizadas","capacidade":"capacidade_nao_verificada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--avaliacao-conformidade-ou-transferencia-confirmadamente--1bdcc61629ba
  Cenário: avaliacao_conformidade_ou_transferencia_confirmadamente_ausente / avaliacoes_protecao_dados_e_capacidade_localizadas
    Dado que os fatos documentados do recorte são {"dossie":"avaliacao_conformidade_ou_transferencia_confirmadamente_ausente","capacidade":"avaliacoes_protecao_dados_e_capacidade_localizadas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--avaliacao-conformidade-ou-transferencia-confirmadamente--bcbd64619bb2
  Cenário: avaliacao_conformidade_ou_transferencia_confirmadamente_ausente / avaliacao_protecao_ou_capacidade_confirmadamente_ausente
    Dado que os fatos documentados do recorte são {"dossie":"avaliacao_conformidade_ou_transferencia_confirmadamente_ausente","capacidade":"avaliacao_protecao_ou_capacidade_confirmadamente_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--avaliacao-conformidade-ou-transferencia-confirmadamente--a278414989ec
  Cenário: avaliacao_conformidade_ou_transferencia_confirmadamente_ausente / capacidade_nao_verificada
    Dado que os fatos documentados do recorte são {"dossie":"avaliacao_conformidade_ou_transferencia_confirmadamente_ausente","capacidade":"capacidade_nao_verificada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--dossie-incompleto-avaliacoes-protecao-dados-e-capacidade--3f6cdfd826bf
  Cenário: dossie_incompleto / avaliacoes_protecao_dados_e_capacidade_localizadas
    Dado que os fatos documentados do recorte são {"dossie":"dossie_incompleto","capacidade":"avaliacoes_protecao_dados_e_capacidade_localizadas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--dossie-incompleto-avaliacao-protecao-ou-capacidade-confi--b90e6a74ca4a
  Cenário: dossie_incompleto / avaliacao_protecao_ou_capacidade_confirmadamente_ausente
    Dado que os fatos documentados do recorte são {"dossie":"dossie_incompleto","capacidade":"avaliacao_protecao_ou_capacidade_confirmadamente_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--dossie-incompleto-capacidade-nao-verificada--14d62ea36fd8
  Cenário: dossie_incompleto / capacidade_nao_verificada
    Dado que os fatos documentados do recorte são {"dossie":"dossie_incompleto","capacidade":"capacidade_nao_verificada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
