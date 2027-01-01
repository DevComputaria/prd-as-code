# language: pt
@requirement_REQ-RC16-R76 @rule_BR-RC16-R76 @rule_BR-RC16-art-22-caput-base
Funcionalidade: Acompanhar adequação de contratos vigentes na entrada em vigor

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-022-caput--cenario--contrato-abrangido-vigente-na-entrada-plano-status-e-evi--b92d1511a2c3
  Cenário: contrato_abrangido_vigente_na_entrada / plano_status_e_evidencia_ate_2026_12_31
    Dado que os fatos documentados do recorte são {"vigencia":"contrato_abrangido_vigente_na_entrada","adequacao":"plano_status_e_evidencia_ate_2026_12_31"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-022-caput--cenario--contrato-abrangido-vigente-na-entrada-atraso-documentado--675e6bd7d5ef
  Cenário: contrato_abrangido_vigente_na_entrada / atraso_documentado
    Dado que os fatos documentados do recorte são {"vigencia":"contrato_abrangido_vigente_na_entrada","adequacao":"atraso_documentado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-022-caput--cenario--contrato-abrangido-vigente-na-entrada-data-ou-evidencia--95ec146b1971
  Cenário: contrato_abrangido_vigente_na_entrada / data_ou_evidencia_nao_disponivel
    Dado que os fatos documentados do recorte são {"vigencia":"contrato_abrangido_vigente_na_entrada","adequacao":"data_ou_evidencia_nao_disponivel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-022-caput--cenario--contrato-novo-classificado-transicao-plano-status-e-evid--7f18f33a5044
  Cenário: contrato_novo_classificado_transicao / plano_status_e_evidencia_ate_2026_12_31
    Dado que os fatos documentados do recorte são {"vigencia":"contrato_novo_classificado_transicao","adequacao":"plano_status_e_evidencia_ate_2026_12_31"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-022-caput--cenario--contrato-novo-classificado-transicao-atraso-documentado--d85350aaa78b
  Cenário: contrato_novo_classificado_transicao / atraso_documentado
    Dado que os fatos documentados do recorte são {"vigencia":"contrato_novo_classificado_transicao","adequacao":"atraso_documentado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-022-caput--cenario--contrato-novo-classificado-transicao-data-ou-evidencia-n--6c86613360f5
  Cenário: contrato_novo_classificado_transicao / data_ou_evidencia_nao_disponivel
    Dado que os fatos documentados do recorte são {"vigencia":"contrato_novo_classificado_transicao","adequacao":"data_ou_evidencia_nao_disponivel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-022-caput--cenario--vigencia-ou-escopo-incerto-plano-status-e-evidencia-ate--08dc24fb7e4b
  Cenário: vigencia_ou_escopo_incerto / plano_status_e_evidencia_ate_2026_12_31
    Dado que os fatos documentados do recorte são {"vigencia":"vigencia_ou_escopo_incerto","adequacao":"plano_status_e_evidencia_ate_2026_12_31"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-022-caput--cenario--vigencia-ou-escopo-incerto-atraso-documentado--bf497c3bc213
  Cenário: vigencia_ou_escopo_incerto / atraso_documentado
    Dado que os fatos documentados do recorte são {"vigencia":"vigencia_ou_escopo_incerto","adequacao":"atraso_documentado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-022-caput--cenario--vigencia-ou-escopo-incerto-data-ou-evidencia-nao-disponi--23a5b437d3ce
  Cenário: vigencia_ou_escopo_incerto / data_ou_evidencia_nao_disponivel
    Dado que os fatos documentados do recorte são {"vigencia":"vigencia_ou_escopo_incerto","adequacao":"data_ou_evidencia_nao_disponivel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
