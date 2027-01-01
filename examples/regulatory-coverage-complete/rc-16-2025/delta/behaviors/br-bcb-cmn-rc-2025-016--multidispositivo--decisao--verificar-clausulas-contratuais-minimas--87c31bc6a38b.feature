# language: pt
@requirement_REQ-RC16-R40 @rule_BR-RC16-R40 @rule_BR-RC16-art-8-caput-base @rule_BR-RC16-art-8-inc-I-base @rule_BR-RC16-art-8-inc-II-base @rule_BR-RC16-art-8-inc-III-base @rule_BR-RC16-art-8-inc-IV-base @rule_BR-RC16-art-8-inc-V-base @rule_BR-RC16-art-8-inc-V-al-a-base @rule_BR-RC16-art-8-inc-V-al-b-base @rule_BR-RC16-art-8-inc-V-al-c-base @rule_BR-RC16-art-8-inc-VI-base @rule_BR-RC16-art-8-inc-VI-embedded @rule_BR-RC16-art-8-inc-VII-base @rule_BR-RC16-art-8-inc-VIII-base @rule_BR-RC16-art-8-inc-IX-base @rule_BR-RC16-art-8-inc-IX-embedded @rule_BR-RC16-art-8-inc-X-base @rule_BR-RC16-art-8-inc-XI-base @rule_BR-RC16-art-8-inc-XI-embedded @rule_BR-RC16-art-8-inc-XII-base @rule_BR-RC16-art-8-inc-XIII-base @rule_BR-RC16-art-8-inc-XIV-base @rule_BR-RC16-art-8-inc-XIV-payment @rule_BR-RC16-art-8-inc-XIV-receipt @rule_BR-RC16-art-8-inc-XIV-deposit @rule_BR-RC16-art-8-inc-XV-base @rule_BR-RC16-art-8-inc-XV-embedded
Funcionalidade: Verificar cláusulas contratuais mínimas

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--quinze-inciso-resultados-distintos-localizacao-por-incis--681c062bd745
  Cenário: quinze_inciso_resultados_distintos / localizacao_por_inciso
    Dado que os fatos documentados do recorte são {"matriz":"quinze_inciso_resultados_distintos","referencias":"localizacao_por_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--quinze-inciso-resultados-distintos-referencia-reutilizad--fe5d839c5f1f
  Cenário: quinze_inciso_resultados_distintos / referencia_reutilizada_incorretamente
    Dado que os fatos documentados do recorte são {"matriz":"quinze_inciso_resultados_distintos","referencias":"referencia_reutilizada_incorretamente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--quinze-inciso-resultados-distintos-localizacoes-incomple--4c2a77d4df0e
  Cenário: quinze_inciso_resultados_distintos / localizacoes_incompletas
    Dado que os fatos documentados do recorte são {"matriz":"quinze_inciso_resultados_distintos","referencias":"localizacoes_incompletas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--inciso-confirmadamente-omitido-localizacao-por-inciso--ea74f08a371e
  Cenário: inciso_confirmadamente_omitido / localizacao_por_inciso
    Dado que os fatos documentados do recorte são {"matriz":"inciso_confirmadamente_omitido","referencias":"localizacao_por_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--inciso-confirmadamente-omitido-referencia-reutilizada-in--53700770fad9
  Cenário: inciso_confirmadamente_omitido / referencia_reutilizada_incorretamente
    Dado que os fatos documentados do recorte são {"matriz":"inciso_confirmadamente_omitido","referencias":"referencia_reutilizada_incorretamente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--inciso-confirmadamente-omitido-localizacoes-incompletas--1459632a849b
  Cenário: inciso_confirmadamente_omitido / localizacoes_incompletas
    Dado que os fatos documentados do recorte são {"matriz":"inciso_confirmadamente_omitido","referencias":"localizacoes_incompletas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--matriz-nao-disponivel-localizacao-por-inciso--7889c0c39f96
  Cenário: matriz_nao_disponivel / localizacao_por_inciso
    Dado que os fatos documentados do recorte são {"matriz":"matriz_nao_disponivel","referencias":"localizacao_por_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--matriz-nao-disponivel-referencia-reutilizada-incorretame--903d02ad5199
  Cenário: matriz_nao_disponivel / referencia_reutilizada_incorretamente
    Dado que os fatos documentados do recorte são {"matriz":"matriz_nao_disponivel","referencias":"referencia_reutilizada_incorretamente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--matriz-nao-disponivel-localizacoes-incompletas--ec1ece7ce2f9
  Cenário: matriz_nao_disponivel / localizacoes_incompletas
    Dado que os fatos documentados do recorte são {"matriz":"matriz_nao_disponivel","referencias":"localizacoes_incompletas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
