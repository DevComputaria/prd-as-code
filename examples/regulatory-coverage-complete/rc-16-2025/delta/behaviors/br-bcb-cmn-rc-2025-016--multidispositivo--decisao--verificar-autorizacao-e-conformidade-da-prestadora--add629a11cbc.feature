# language: pt
@requirement_REQ-RC16-R14 @rule_BR-RC16-R14 @rule_BR-RC16-art-4-par-1-inc-I-base @rule_BR-RC16-art-4-par-1-inc-I-al-a-base @rule_BR-RC16-art-4-par-1-inc-I-al-b-base @rule_BR-RC16-art-4-par-1-inc-I-al-c-base
Funcionalidade: Verificar autorização e conformidade da prestadora

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--documento-vigente-servico-servico-consta-escopo--5434db29aff8
  Cenário: documento_vigente_servico / servico_consta_escopo
    Dado que os fatos documentados do recorte são {"autorizacao":"documento_vigente_servico","enquadramento":"servico_consta_escopo"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--documento-vigente-servico-servico-fora-escopo-confirmado--ae3389378bcb
  Cenário: documento_vigente_servico / servico_fora_escopo_confirmado
    Dado que os fatos documentados do recorte são {"autorizacao":"documento_vigente_servico","enquadramento":"servico_fora_escopo_confirmado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--documento-vigente-servico-escopo-nao-aferido--e4555fca8e08
  Cenário: documento_vigente_servico / escopo_nao_aferido
    Dado que os fatos documentados do recorte são {"autorizacao":"documento_vigente_servico","enquadramento":"escopo_nao_aferido"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--documento-vencido-servico-consta-escopo--7645dc7dd53e
  Cenário: documento_vencido / servico_consta_escopo
    Dado que os fatos documentados do recorte são {"autorizacao":"documento_vencido","enquadramento":"servico_consta_escopo"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--documento-vencido-servico-fora-escopo-confirmado--52bfcc24cdd9
  Cenário: documento_vencido / servico_fora_escopo_confirmado
    Dado que os fatos documentados do recorte são {"autorizacao":"documento_vencido","enquadramento":"servico_fora_escopo_confirmado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--documento-vencido-escopo-nao-aferido--638b366f9fed
  Cenário: documento_vencido / escopo_nao_aferido
    Dado que os fatos documentados do recorte são {"autorizacao":"documento_vencido","enquadramento":"escopo_nao_aferido"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--documento-ausente-servico-consta-escopo--892df37fbe3c
  Cenário: documento_ausente / servico_consta_escopo
    Dado que os fatos documentados do recorte são {"autorizacao":"documento_ausente","enquadramento":"servico_consta_escopo"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--documento-ausente-servico-fora-escopo-confirmado--c5a0ecf93d51
  Cenário: documento_ausente / servico_fora_escopo_confirmado
    Dado que os fatos documentados do recorte são {"autorizacao":"documento_ausente","enquadramento":"servico_fora_escopo_confirmado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--documento-ausente-escopo-nao-aferido--008834bfbf8f
  Cenário: documento_ausente / escopo_nao_aferido
    Dado que os fatos documentados do recorte são {"autorizacao":"documento_ausente","enquadramento":"escopo_nao_aferido"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
