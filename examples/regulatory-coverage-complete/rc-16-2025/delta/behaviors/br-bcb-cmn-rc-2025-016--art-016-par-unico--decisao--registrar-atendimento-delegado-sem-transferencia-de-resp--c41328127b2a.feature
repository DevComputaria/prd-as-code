# language: pt
@requirement_REQ-RC16-R66 @rule_BR-RC16-R66 @rule_BR-RC16-art-16-par-unico-base
Funcionalidade: Registrar atendimento delegado sem transferência de responsabilidade

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-016-par-unico--cenario--agente-e-informacao-compartilhada-documentados-prestador--f250c4a59412
  Cenário: agente_e_informacao_compartilhada_documentados / prestadora_preservada
    Dado que os fatos documentados do recorte são {"atendimento":"agente_e_informacao_compartilhada_documentados","responsavel":"prestadora_preservada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-016-par-unico--cenario--agente-e-informacao-compartilhada-documentados-prestador--c704f0e50573
  Cenário: agente_e_informacao_compartilhada_documentados / prestadora_excluida_responsabilidade
    Dado que os fatos documentados do recorte são {"atendimento":"agente_e_informacao_compartilhada_documentados","responsavel":"prestadora_excluida_responsabilidade"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-016-par-unico--cenario--agente-e-informacao-compartilhada-documentados-responsav--dc5472d404a5
  Cenário: agente_e_informacao_compartilhada_documentados / responsavel_nao_documentado
    Dado que os fatos documentados do recorte são {"atendimento":"agente_e_informacao_compartilhada_documentados","responsavel":"responsavel_nao_documentado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-016-par-unico--cenario--agente-incorreto-registrado-prestadora-preservada--896e8a043f04
  Cenário: agente_incorreto_registrado / prestadora_preservada
    Dado que os fatos documentados do recorte são {"atendimento":"agente_incorreto_registrado","responsavel":"prestadora_preservada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-016-par-unico--cenario--agente-incorreto-registrado-prestadora-excluida-responsa--51be19baa71c
  Cenário: agente_incorreto_registrado / prestadora_excluida_responsabilidade
    Dado que os fatos documentados do recorte são {"atendimento":"agente_incorreto_registrado","responsavel":"prestadora_excluida_responsabilidade"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-016-par-unico--cenario--agente-incorreto-registrado-responsavel-nao-documentado--8bc5ce985f96
  Cenário: agente_incorreto_registrado / responsavel_nao_documentado
    Dado que os fatos documentados do recorte são {"atendimento":"agente_incorreto_registrado","responsavel":"responsavel_nao_documentado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-016-par-unico--cenario--delegacao-ou-dados-incerto-prestadora-preservada--197bc39d6a06
  Cenário: delegacao_ou_dados_incerto / prestadora_preservada
    Dado que os fatos documentados do recorte são {"atendimento":"delegacao_ou_dados_incerto","responsavel":"prestadora_preservada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-016-par-unico--cenario--delegacao-ou-dados-incerto-prestadora-excluida-responsab--83fb6f838a5c
  Cenário: delegacao_ou_dados_incerto / prestadora_excluida_responsabilidade
    Dado que os fatos documentados do recorte são {"atendimento":"delegacao_ou_dados_incerto","responsavel":"prestadora_excluida_responsabilidade"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-016-par-unico--cenario--delegacao-ou-dados-incerto-responsavel-nao-documentado--1a1de1626ac9
  Cenário: delegacao_ou_dados_incerto / responsavel_nao_documentado
    Dado que os fatos documentados do recorte são {"atendimento":"delegacao_ou_dados_incerto","responsavel":"responsavel_nao_documentado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
