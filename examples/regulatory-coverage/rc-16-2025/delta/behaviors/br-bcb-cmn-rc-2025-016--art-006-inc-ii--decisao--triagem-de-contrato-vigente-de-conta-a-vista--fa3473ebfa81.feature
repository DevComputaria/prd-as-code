# language: pt
@requirement_REQ-RC16-R26 @rule_BR-RC16-R26 @rule_BR-RC16-art-6-inc-II-base
Funcionalidade: Triagem de contrato vigente de conta à vista

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-ii--cenario--outro-contrato-a-vista-e-excecao-comprovada--7c39eb92e591
  Cenário: Outro contrato à vista e exceção comprovada
    Dado que os fatos documentados do recorte são {"outroContratoVista":"VIGENTE","excecao":"COMPROVADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-ii--cenario--conflito-vigente-e-excecao-nao-se-aplica--f84e2fc2cba1
  Cenário: Conflito vigente e exceção não se aplica
    Dado que os fatos documentados do recorte são {"outroContratoVista":"VIGENTE","excecao":"NAO_APLICAVEL"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-ii--cenario--busca-documentada-nao-identificou-contrato-do-tipo--4da7af8363f4
  Cenário: Busca documentada não identificou contrato do tipo
    Dado que os fatos documentados do recorte são {"outroContratoVista":"NAO_IDENTIFICADO_BUSCA_DOCUMENTADA","excecao":"INCERTA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-ii--cenario--sem-visibilidade-dos-contratos--e8dd31b1d7da
  Cenário: Sem visibilidade dos contratos
    Dado que os fatos documentados do recorte são {"outroContratoVista":"SEM_VISIBILIDADE","excecao":"COMPROVADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-ii--cenario--conflito-encontrado-mas-excecao-indeterminada--89aca557643d
  Cenário: Conflito encontrado mas exceção indeterminada
    Dado que os fatos documentados do recorte são {"outroContratoVista":"VIGENTE","excecao":"INCERTA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
