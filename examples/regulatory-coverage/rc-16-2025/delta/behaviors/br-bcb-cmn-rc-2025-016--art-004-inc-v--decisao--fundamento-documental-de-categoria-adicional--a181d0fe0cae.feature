# language: pt
@requirement_REQ-RC16-R13 @rule_BR-RC16-R13
Funcionalidade: Fundamento documental de categoria adicional

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-v--cenario--ato-dispositivo-versao-e-vigencia-referenciados--f2a1fea74b3b
  Cenário: Ato dispositivo versão e vigência referenciados
    Dado que os fatos documentados do recorte são {"ato":"IDENTIFICADO","vigencia":"APLICAVEL"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-v--cenario--ato-identificado-mas-fora-da-vigencia-aplicavel--7add6657e3f3
  Cenário: Ato identificado mas fora da vigência aplicável
    Dado que os fatos documentados do recorte são {"ato":"IDENTIFICADO","vigencia":"NAO_APLICAVEL"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-v--cenario--ato-sem-fundamento-disponivel--a796012c487f
  Cenário: Ato sem fundamento disponível
    Dado que os fatos documentados do recorte são {"ato":"AUSENTE","vigencia":"INDETERMINADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-v--cenario--vigencia-nao-demonstrada--97e58311acc5
  Cenário: Vigência não demonstrada
    Dado que os fatos documentados do recorte são {"ato":"IDENTIFICADO","vigencia":"INDETERMINADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
