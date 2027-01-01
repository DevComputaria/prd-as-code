# language: pt
@requirement_REQ-RC16-R40-I @rule_BR-RC16-R40 @rule_BR-RC16-art-8-inc-I-base
Funcionalidade: Cláusula I — Objeto contratual

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-i--cenario--objeto-corresponde-servico-trecho-localizado--3f6fc8249bc8
  Cenário: objeto_corresponde_servico / trecho_localizado
    Dado que os fatos documentados do recorte são {"objeto_servico":"objeto_corresponde_servico","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-i--cenario--objeto-corresponde-servico-trecho-de-outro-inciso--cc53a96b0235
  Cenário: objeto_corresponde_servico / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"objeto_servico":"objeto_corresponde_servico","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-i--cenario--objeto-corresponde-servico-trecho-ausente--7ea4a3bb0198
  Cenário: objeto_corresponde_servico / trecho_ausente
    Dado que os fatos documentados do recorte são {"objeto_servico":"objeto_corresponde_servico","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-i--cenario--objeto-diverge-servico-trecho-localizado--ef142deded19
  Cenário: objeto_diverge_servico / trecho_localizado
    Dado que os fatos documentados do recorte são {"objeto_servico":"objeto_diverge_servico","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-i--cenario--objeto-diverge-servico-trecho-de-outro-inciso--bbbd60cca4e7
  Cenário: objeto_diverge_servico / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"objeto_servico":"objeto_diverge_servico","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-i--cenario--objeto-diverge-servico-trecho-ausente--b260a3d982b6
  Cenário: objeto_diverge_servico / trecho_ausente
    Dado que os fatos documentados do recorte são {"objeto_servico":"objeto_diverge_servico","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-i--cenario--objeto-inconclusivo-trecho-localizado--37cbed83e08b
  Cenário: objeto_inconclusivo / trecho_localizado
    Dado que os fatos documentados do recorte são {"objeto_servico":"objeto_inconclusivo","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-i--cenario--objeto-inconclusivo-trecho-de-outro-inciso--c46f4e251867
  Cenário: objeto_inconclusivo / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"objeto_servico":"objeto_inconclusivo","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-i--cenario--objeto-inconclusivo-trecho-ausente--0acd3ab515e6
  Cenário: objeto_inconclusivo / trecho_ausente
    Dado que os fatos documentados do recorte são {"objeto_servico":"objeto_inconclusivo","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
