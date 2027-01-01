# language: pt
@requirement_REQ-RC16-R40-VIII @rule_BR-RC16-R40 @rule_BR-RC16-art-8-inc-VIII-base
Funcionalidade: Cláusula VIII — Medidas por determinação do BCB

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-viii--cenario--previsao-medida-por-determinacao-bcb-trecho-localizado--cb7710742c50
  Cenário: previsao_medida_por_determinacao_bcb / trecho_localizado
    Dado que os fatos documentados do recorte são {"medida_bcb":"previsao_medida_por_determinacao_bcb","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-viii--cenario--previsao-medida-por-determinacao-bcb-trecho-de-outro-inc--571c6f3605bb
  Cenário: previsao_medida_por_determinacao_bcb / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"medida_bcb":"previsao_medida_por_determinacao_bcb","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-viii--cenario--previsao-medida-por-determinacao-bcb-trecho-ausente--24208723d3c4
  Cenário: previsao_medida_por_determinacao_bcb / trecho_ausente
    Dado que os fatos documentados do recorte são {"medida_bcb":"previsao_medida_por_determinacao_bcb","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-viii--cenario--clausula-exclui-medida-bcb-trecho-localizado--8cdfce996b73
  Cenário: clausula_exclui_medida_bcb / trecho_localizado
    Dado que os fatos documentados do recorte são {"medida_bcb":"clausula_exclui_medida_bcb","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-viii--cenario--clausula-exclui-medida-bcb-trecho-de-outro-inciso--e7d3ce901950
  Cenário: clausula_exclui_medida_bcb / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"medida_bcb":"clausula_exclui_medida_bcb","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-viii--cenario--clausula-exclui-medida-bcb-trecho-ausente--710f44fe44ed
  Cenário: clausula_exclui_medida_bcb / trecho_ausente
    Dado que os fatos documentados do recorte são {"medida_bcb":"clausula_exclui_medida_bcb","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-viii--cenario--previsao-inconclusiva-trecho-localizado--13bb415db4cf
  Cenário: previsao_inconclusiva / trecho_localizado
    Dado que os fatos documentados do recorte são {"medida_bcb":"previsao_inconclusiva","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-viii--cenario--previsao-inconclusiva-trecho-de-outro-inciso--ff9fd28747c2
  Cenário: previsao_inconclusiva / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"medida_bcb":"previsao_inconclusiva","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-viii--cenario--previsao-inconclusiva-trecho-ausente--8d6a1549bf66
  Cenário: previsao_inconclusiva / trecho_ausente
    Dado que os fatos documentados do recorte são {"medida_bcb":"previsao_inconclusiva","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
