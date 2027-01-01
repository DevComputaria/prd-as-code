# language: pt
@requirement_REQ-RC16-R80 @rule_BR-RC16-R80 @rule_BR-RC16-art-24-par-unico-base
Funcionalidade: Cronologia da manifestação da prestadora

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-024-par-unico--cenario--manifestacao-documentada-precede-decisao--887e80dcb5fa
  Cenário: Manifestação documentada precede decisão
    Dado que os fatos documentados do recorte são {"manifestacao":"DOCUMENTADA","cronologia":"PRECEDE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-024-par-unico--cenario--decisao-antecede-manifestacao-registrada--383dfc126e61
  Cenário: Decisão antecede manifestação registrada
    Dado que os fatos documentados do recorte são {"manifestacao":"DOCUMENTADA","cronologia":"DECISAO_ANTERIOR"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-024-par-unico--cenario--manifestacao-nao-localizada--38372ddca2fd
  Cenário: Manifestação não localizada
    Dado que os fatos documentados do recorte são {"manifestacao":"SEM_DOCUMENTO","cronologia":"INDETERMINADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-024-par-unico--cenario--documento-encontrado-mas-data-nao-confirmada--7f6c811ba7aa
  Cenário: Documento encontrado mas data não confirmada
    Dado que os fatos documentados do recorte são {"manifestacao":"DOCUMENTADA","cronologia":"INDETERMINADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
