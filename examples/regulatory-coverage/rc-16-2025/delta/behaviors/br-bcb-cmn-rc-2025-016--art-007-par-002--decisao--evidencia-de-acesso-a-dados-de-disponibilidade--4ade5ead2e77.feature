# language: pt
@requirement_REQ-RC16-R36 @rule_BR-RC16-R36 @rule_BR-RC16-art-7-par-2-base
Funcionalidade: Evidência de acesso a dados de disponibilidade

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-002--cenario--acesso-confirmado-a-dado-sobre-servico-disponivel--bb6e06e6e788
  Cenário: Acesso confirmado a dado sobre serviço disponível
    Dado que os fatos documentados do recorte são {"acesso":"CONFIRMADO","informacao":"DISPONIVEL"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-002--cenario--acesso-confirmado-a-informacao-de-indisponibilidade--578b6b5dba8e
  Cenário: Acesso confirmado a informação de indisponibilidade
    Dado que os fatos documentados do recorte são {"acesso":"CONFIRMADO","informacao":"INDISPONIVEL"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-002--cenario--prestadora-teve-acesso-negado--fcccf69956eb
  Cenário: Prestadora teve acesso negado
    Dado que os fatos documentados do recorte são {"acesso":"NEGADO","informacao":"DISPONIVEL"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-002--cenario--acesso-nao-demonstrado--571f7b5d1b42
  Cenário: Acesso não demonstrado
    Dado que os fatos documentados do recorte são {"acesso":"INCERTO","informacao":"SEM_DADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-par-002--cenario--acesso-ao-canal-mas-falta-informacao-para-o-periodo--c4b04b484666
  Cenário: Acesso ao canal mas falta informação para o período
    Dado que os fatos documentados do recorte são {"acesso":"CONFIRMADO","informacao":"SEM_DADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
