# language: pt
@requirement_REQ-RC16-R40-X @rule_BR-RC16-R40 @rule_BR-RC16-art-8-inc-X-base
Funcionalidade: Cláusula X — Tratamento de demandas

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-x--cenario--procedimento-responsavel-prestadora-trecho-localizado--8e03d04879e3
  Cenário: procedimento_responsavel_prestadora / trecho_localizado
    Dado que os fatos documentados do recorte são {"demandas":"procedimento_responsavel_prestadora","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-x--cenario--procedimento-responsavel-prestadora-trecho-de-outro-inci--0c675c9c3ac2
  Cenário: procedimento_responsavel_prestadora / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"demandas":"procedimento_responsavel_prestadora","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-x--cenario--procedimento-responsavel-prestadora-trecho-ausente--da35e3e911c5
  Cenário: procedimento_responsavel_prestadora / trecho_ausente
    Dado que os fatos documentados do recorte são {"demandas":"procedimento_responsavel_prestadora","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-x--cenario--prestadora-excluida-responsabilidade-trecho-localizado--75739ecfdd59
  Cenário: prestadora_excluida_responsabilidade / trecho_localizado
    Dado que os fatos documentados do recorte são {"demandas":"prestadora_excluida_responsabilidade","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-x--cenario--prestadora-excluida-responsabilidade-trecho-de-outro-inc--e01d335982ba
  Cenário: prestadora_excluida_responsabilidade / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"demandas":"prestadora_excluida_responsabilidade","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-x--cenario--prestadora-excluida-responsabilidade-trecho-ausente--3356f6a704d5
  Cenário: prestadora_excluida_responsabilidade / trecho_ausente
    Dado que os fatos documentados do recorte são {"demandas":"prestadora_excluida_responsabilidade","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-x--cenario--procedimento-inconclusivo-trecho-localizado--a752482ca4da
  Cenário: procedimento_inconclusivo / trecho_localizado
    Dado que os fatos documentados do recorte são {"demandas":"procedimento_inconclusivo","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-x--cenario--procedimento-inconclusivo-trecho-de-outro-inciso--7afa79d3075a
  Cenário: procedimento_inconclusivo / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"demandas":"procedimento_inconclusivo","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-x--cenario--procedimento-inconclusivo-trecho-ausente--3e9f32a4cf6a
  Cenário: procedimento_inconclusivo / trecho_ausente
    Dado que os fatos documentados do recorte são {"demandas":"procedimento_inconclusivo","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
