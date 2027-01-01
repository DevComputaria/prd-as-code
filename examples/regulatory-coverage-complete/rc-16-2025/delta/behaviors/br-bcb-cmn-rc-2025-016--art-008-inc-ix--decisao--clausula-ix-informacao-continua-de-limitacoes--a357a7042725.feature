# language: pt
@requirement_REQ-RC16-R40-IX @rule_BR-RC16-R40 @rule_BR-RC16-art-8-inc-IX-base @rule_BR-RC16-art-8-inc-IX-embedded
Funcionalidade: Cláusula IX — Informação contínua de limitações

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-ix--cenario--dever-permanente-e-canal-trecho-localizado--9691eebe8d52
  Cenário: dever_permanente_e_canal / trecho_localizado
    Dado que os fatos documentados do recorte são {"limitacoes":"dever_permanente_e_canal","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-ix--cenario--dever-permanente-e-canal-trecho-de-outro-inciso--f9a68ccc3a73
  Cenário: dever_permanente_e_canal / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"limitacoes":"dever_permanente_e_canal","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-ix--cenario--dever-permanente-e-canal-trecho-ausente--816a19b0deb3
  Cenário: dever_permanente_e_canal / trecho_ausente
    Dado que os fatos documentados do recorte são {"limitacoes":"dever_permanente_e_canal","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-ix--cenario--dever-restrito-aviso-inicial-trecho-localizado--0b6e13f4daad
  Cenário: dever_restrito_aviso_inicial / trecho_localizado
    Dado que os fatos documentados do recorte são {"limitacoes":"dever_restrito_aviso_inicial","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-ix--cenario--dever-restrito-aviso-inicial-trecho-de-outro-inciso--981f0fa9aea0
  Cenário: dever_restrito_aviso_inicial / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"limitacoes":"dever_restrito_aviso_inicial","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-ix--cenario--dever-restrito-aviso-inicial-trecho-ausente--5b7dbae8e103
  Cenário: dever_restrito_aviso_inicial / trecho_ausente
    Dado que os fatos documentados do recorte são {"limitacoes":"dever_restrito_aviso_inicial","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-ix--cenario--canal-ou-dever-incerto-trecho-localizado--a39d05540d4c
  Cenário: canal_ou_dever_incerto / trecho_localizado
    Dado que os fatos documentados do recorte são {"limitacoes":"canal_ou_dever_incerto","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-ix--cenario--canal-ou-dever-incerto-trecho-de-outro-inciso--b285ddf2252d
  Cenário: canal_ou_dever_incerto / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"limitacoes":"canal_ou_dever_incerto","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-ix--cenario--canal-ou-dever-incerto-trecho-ausente--6676c686c26f
  Cenário: canal_ou_dever_incerto / trecho_ausente
    Dado que os fatos documentados do recorte são {"limitacoes":"canal_ou_dever_incerto","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
