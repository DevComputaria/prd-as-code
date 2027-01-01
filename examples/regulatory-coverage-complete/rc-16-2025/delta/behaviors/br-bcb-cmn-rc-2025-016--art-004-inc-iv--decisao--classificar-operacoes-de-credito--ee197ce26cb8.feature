# language: pt
@requirement_REQ-RC16-R12 @rule_BR-RC16-R12
Funcionalidade: Classificar operações de crédito

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-iv--cenario--somente-fases-pactuadas-trecho-fases-localizado--0bd69ebc7479
  Cenário: somente_fases_pactuadas / trecho_fases_localizado
    Dado que os fatos documentados do recorte são {"fases_registradas":"somente_fases_pactuadas","contrato":"trecho_fases_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-iv--cenario--somente-fases-pactuadas-trecho-contradiz-registro--58d094def20e
  Cenário: somente_fases_pactuadas / trecho_contradiz_registro
    Dado que os fatos documentados do recorte são {"fases_registradas":"somente_fases_pactuadas","contrato":"trecho_contradiz_registro"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-iv--cenario--somente-fases-pactuadas-trecho-nao-localizado--0816267e594b
  Cenário: somente_fases_pactuadas / trecho_nao_localizado
    Dado que os fatos documentados do recorte são {"fases_registradas":"somente_fases_pactuadas","contrato":"trecho_nao_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-iv--cenario--fase-nao-pactuada-registrada-trecho-fases-localizado--89a526138b6d
  Cenário: fase_nao_pactuada_registrada / trecho_fases_localizado
    Dado que os fatos documentados do recorte são {"fases_registradas":"fase_nao_pactuada_registrada","contrato":"trecho_fases_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-iv--cenario--fase-nao-pactuada-registrada-trecho-contradiz-registro--a2177ae279d0
  Cenário: fase_nao_pactuada_registrada / trecho_contradiz_registro
    Dado que os fatos documentados do recorte são {"fases_registradas":"fase_nao_pactuada_registrada","contrato":"trecho_contradiz_registro"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-iv--cenario--fase-nao-pactuada-registrada-trecho-nao-localizado--a6bae1b5a3f5
  Cenário: fase_nao_pactuada_registrada / trecho_nao_localizado
    Dado que os fatos documentados do recorte são {"fases_registradas":"fase_nao_pactuada_registrada","contrato":"trecho_nao_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-iv--cenario--fases-desconhecidas-trecho-fases-localizado--182c7025f219
  Cenário: fases_desconhecidas / trecho_fases_localizado
    Dado que os fatos documentados do recorte são {"fases_registradas":"fases_desconhecidas","contrato":"trecho_fases_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-iv--cenario--fases-desconhecidas-trecho-contradiz-registro--900c38c3ddf3
  Cenário: fases_desconhecidas / trecho_contradiz_registro
    Dado que os fatos documentados do recorte são {"fases_registradas":"fases_desconhecidas","contrato":"trecho_contradiz_registro"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-inc-iv--cenario--fases-desconhecidas-trecho-nao-localizado--07405ff5a037
  Cenário: fases_desconhecidas / trecho_nao_localizado
    Dado que os fatos documentados do recorte são {"fases_registradas":"fases_desconhecidas","contrato":"trecho_nao_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
