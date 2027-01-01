# language: pt
@requirement_REQ-RC16-R10 @rule_BR-RC16-R10
Funcionalidade: Classificar pagamentos por contas

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-ii--cenario--modalidade-inciso-i-conta-associada--896775e466db
  Cenário: modalidade_inciso_I / conta_associada
    Dado que os fatos documentados do recorte são {"modalidade":"modalidade_inciso_I","vinculo":"conta_associada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-ii--cenario--modalidade-inciso-i-conta-associada-incorreta--0af1920c4f63
  Cenário: modalidade_inciso_I / conta_associada_incorreta
    Dado que os fatos documentados do recorte são {"modalidade":"modalidade_inciso_I","vinculo":"conta_associada_incorreta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-ii--cenario--modalidade-inciso-i-vinculo-ausente--cbef333c3018
  Cenário: modalidade_inciso_I / vinculo_ausente
    Dado que os fatos documentados do recorte são {"modalidade":"modalidade_inciso_I","vinculo":"vinculo_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-ii--cenario--modalidade-fora-inciso-i-conta-associada--f1b3cdab9e05
  Cenário: modalidade_fora_inciso_I / conta_associada
    Dado que os fatos documentados do recorte são {"modalidade":"modalidade_fora_inciso_I","vinculo":"conta_associada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-ii--cenario--modalidade-fora-inciso-i-conta-associada-incorreta--52fd1f72d8c2
  Cenário: modalidade_fora_inciso_I / conta_associada_incorreta
    Dado que os fatos documentados do recorte são {"modalidade":"modalidade_fora_inciso_I","vinculo":"conta_associada_incorreta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-ii--cenario--modalidade-fora-inciso-i-vinculo-ausente--0fe723849fe4
  Cenário: modalidade_fora_inciso_I / vinculo_ausente
    Dado que os fatos documentados do recorte são {"modalidade":"modalidade_fora_inciso_I","vinculo":"vinculo_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-ii--cenario--modalidade-desconhecida-conta-associada--a62ad0e8f81c
  Cenário: modalidade_desconhecida / conta_associada
    Dado que os fatos documentados do recorte são {"modalidade":"modalidade_desconhecida","vinculo":"conta_associada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-ii--cenario--modalidade-desconhecida-conta-associada-incorreta--2833b035447f
  Cenário: modalidade_desconhecida / conta_associada_incorreta
    Dado que os fatos documentados do recorte são {"modalidade":"modalidade_desconhecida","vinculo":"conta_associada_incorreta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-ii--cenario--modalidade-desconhecida-vinculo-ausente--d3efee21a72b
  Cenário: modalidade_desconhecida / vinculo_ausente
    Dado que os fatos documentados do recorte são {"modalidade":"modalidade_desconhecida","vinculo":"vinculo_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
