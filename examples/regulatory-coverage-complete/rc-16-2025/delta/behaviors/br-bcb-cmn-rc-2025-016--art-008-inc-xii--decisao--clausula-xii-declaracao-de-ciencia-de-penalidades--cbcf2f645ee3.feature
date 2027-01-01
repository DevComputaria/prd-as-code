# language: pt
@requirement_REQ-RC16-R40-XII @rule_BR-RC16-R40 @rule_BR-RC16-art-8-inc-XII-base
Funcionalidade: Cláusula XII — Declaração de ciência de penalidades

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xii--cenario--ciencia-penalidades-duas-leis-trecho-localizado--71f6d6fc9be9
  Cenário: ciencia_penalidades_duas_leis / trecho_localizado
    Dado que os fatos documentados do recorte são {"declaracao":"ciencia_penalidades_duas_leis","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xii--cenario--ciencia-penalidades-duas-leis-trecho-de-outro-inciso--ff7466f0fa39
  Cenário: ciencia_penalidades_duas_leis / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"declaracao":"ciencia_penalidades_duas_leis","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xii--cenario--ciencia-penalidades-duas-leis-trecho-ausente--6279226fd344
  Cenário: ciencia_penalidades_duas_leis / trecho_ausente
    Dado que os fatos documentados do recorte são {"declaracao":"ciencia_penalidades_duas_leis","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xii--cenario--declaracao-restringe-uma-lei-trecho-localizado--d7eb5e3a9dd4
  Cenário: declaracao_restringe_uma_lei / trecho_localizado
    Dado que os fatos documentados do recorte são {"declaracao":"declaracao_restringe_uma_lei","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xii--cenario--declaracao-restringe-uma-lei-trecho-de-outro-inciso--0c15a610fabd
  Cenário: declaracao_restringe_uma_lei / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"declaracao":"declaracao_restringe_uma_lei","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xii--cenario--declaracao-restringe-uma-lei-trecho-ausente--14931b84db5f
  Cenário: declaracao_restringe_uma_lei / trecho_ausente
    Dado que os fatos documentados do recorte são {"declaracao":"declaracao_restringe_uma_lei","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xii--cenario--declaracao-inconclusiva-trecho-localizado--fc1c76a1cfcd
  Cenário: declaracao_inconclusiva / trecho_localizado
    Dado que os fatos documentados do recorte são {"declaracao":"declaracao_inconclusiva","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xii--cenario--declaracao-inconclusiva-trecho-de-outro-inciso--bfab3caa92d4
  Cenário: declaracao_inconclusiva / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"declaracao":"declaracao_inconclusiva","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xii--cenario--declaracao-inconclusiva-trecho-ausente--4e7b3d3122b6
  Cenário: declaracao_inconclusiva / trecho_ausente
    Dado que os fatos documentados do recorte são {"declaracao":"declaracao_inconclusiva","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
