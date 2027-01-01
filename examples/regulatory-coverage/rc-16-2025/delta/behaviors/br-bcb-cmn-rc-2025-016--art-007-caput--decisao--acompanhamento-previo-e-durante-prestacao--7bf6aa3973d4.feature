# language: pt
@requirement_REQ-RC16-R32 @rule_BR-RC16-R32 @rule_BR-RC16-art-7-caput-base
Funcionalidade: Acompanhamento prévio e durante prestação

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-caput--cenario--pre-contratacao-com-historico-previo--f0fb8df18492
  Cenário: Pré-contratação com histórico prévio
    Dado que os fatos documentados do recorte são {"fase":"PRE_CONTRATACAO","registro":"APENAS_PREVIO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-caput--cenario--durante-prestacao-so-constam-registros-previos--40bd53373e18
  Cenário: Durante prestação só constam registros prévios
    Dado que os fatos documentados do recorte são {"fase":"PRESTACAO","registro":"APENAS_PREVIO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-caput--cenario--na-prestacao-constam-ambas-fases--c481078a999a
  Cenário: Na prestação constam ambas fases
    Dado que os fatos documentados do recorte são {"fase":"PRESTACAO","registro":"PREVIO_E_DURANTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-caput--cenario--fase-desconhecida--c6dbcc16e092
  Cenário: Fase desconhecida
    Dado que os fatos documentados do recorte são {"fase":"INDEFINIDA","registro":"SEM_DADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-caput--cenario--pre-contratacao-sem-registro-previo-apesar-de-registro-d--bc74d4108f3b
  Cenário: Pré-contratação sem registro prévio apesar de registro durante
    Dado que os fatos documentados do recorte são {"fase":"PRE_CONTRATACAO","registro":"SOMENTE_DURANTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-caput--cenario--prestacao-sem-registros-previos-localizados--1879c2fcfce8
  Cenário: Prestação sem registros prévios localizados
    Dado que os fatos documentados do recorte são {"fase":"PRESTACAO","registro":"SOMENTE_DURANTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-caput--cenario--previa-sem-dados--a84a325d35f5
  Cenário: Prévia sem dados
    Dado que os fatos documentados do recorte são {"fase":"PRE_CONTRATACAO","registro":"SEM_DADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-caput--cenario--prestacao-sem-dados--04316b7a9070
  Cenário: Prestação sem dados
    Dado que os fatos documentados do recorte são {"fase":"PRESTACAO","registro":"SEM_DADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-caput--cenario--registros-previos-e-durante-disponiveis-na-consulta--554629c3990d
  Cenário: Registros prévios e durante disponíveis na consulta
    Dado que os fatos documentados do recorte são {"fase":"PRE_CONTRATACAO","registro":"PREVIO_E_DURANTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"
