# language: pt
@requirement_REQ-RC16-R11 @rule_BR-RC16-R11
Funcionalidade: Classificar serviços de credenciamento

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-iii--cenario--credenciamento-aceitacao-arranjo-identificado--886f48f22def
  Cenário: credenciamento_aceitacao / arranjo_identificado
    Dado que os fatos documentados do recorte são {"atividade":"credenciamento_aceitacao","arranjo":"arranjo_identificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-iii--cenario--credenciamento-aceitacao-arranjo-identificado-incorreto--d0aaa80351bf
  Cenário: credenciamento_aceitacao / arranjo_identificado_incorreto
    Dado que os fatos documentados do recorte são {"atividade":"credenciamento_aceitacao","arranjo":"arranjo_identificado_incorreto"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-iii--cenario--credenciamento-aceitacao-arranjo-nao-identificado--7820e075ab30
  Cenário: credenciamento_aceitacao / arranjo_nao_identificado
    Dado que os fatos documentados do recorte são {"atividade":"credenciamento_aceitacao","arranjo":"arranjo_nao_identificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-iii--cenario--atividade-distinta-arranjo-identificado--49d1af0c6cbf
  Cenário: atividade_distinta / arranjo_identificado
    Dado que os fatos documentados do recorte são {"atividade":"atividade_distinta","arranjo":"arranjo_identificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-iii--cenario--atividade-distinta-arranjo-identificado-incorreto--a77c535ced36
  Cenário: atividade_distinta / arranjo_identificado_incorreto
    Dado que os fatos documentados do recorte são {"atividade":"atividade_distinta","arranjo":"arranjo_identificado_incorreto"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-iii--cenario--atividade-distinta-arranjo-nao-identificado--3e3b0d55598c
  Cenário: atividade_distinta / arranjo_nao_identificado
    Dado que os fatos documentados do recorte são {"atividade":"atividade_distinta","arranjo":"arranjo_nao_identificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-iii--cenario--atividade-incerta-arranjo-identificado--cd0af8464c0e
  Cenário: atividade_incerta / arranjo_identificado
    Dado que os fatos documentados do recorte são {"atividade":"atividade_incerta","arranjo":"arranjo_identificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-iii--cenario--atividade-incerta-arranjo-identificado-incorreto--51bcd70b099f
  Cenário: atividade_incerta / arranjo_identificado_incorreto
    Dado que os fatos documentados do recorte são {"atividade":"atividade_incerta","arranjo":"arranjo_identificado_incorreto"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-iii--cenario--atividade-incerta-arranjo-nao-identificado--762f55111861
  Cenário: atividade_incerta / arranjo_nao_identificado
    Dado que os fatos documentados do recorte são {"atividade":"atividade_incerta","arranjo":"arranjo_nao_identificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
