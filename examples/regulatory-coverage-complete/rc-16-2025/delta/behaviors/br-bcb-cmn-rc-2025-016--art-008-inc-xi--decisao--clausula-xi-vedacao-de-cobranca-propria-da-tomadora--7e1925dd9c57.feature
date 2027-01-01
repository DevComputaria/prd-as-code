# language: pt
@requirement_REQ-RC16-R40-XI @rule_BR-RC16-R40 @rule_BR-RC16-art-8-inc-XI-base @rule_BR-RC16-art-8-inc-XI-embedded
Funcionalidade: Cláusula XI — Vedação de cobrança própria da tomadora

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xi--cenario--vedacao-tarifa-comissao-remuneracao-propria-trecho-local--a122257104f4
  Cenário: vedacao_tarifa_comissao_remuneracao_propria / trecho_localizado
    Dado que os fatos documentados do recorte são {"cobranca":"vedacao_tarifa_comissao_remuneracao_propria","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xi--cenario--vedacao-tarifa-comissao-remuneracao-propria-trecho-de-ou--31b6d5f760cb
  Cenário: vedacao_tarifa_comissao_remuneracao_propria / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"cobranca":"vedacao_tarifa_comissao_remuneracao_propria","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xi--cenario--vedacao-tarifa-comissao-remuneracao-propria-trecho-ausen--62a29028982c
  Cenário: vedacao_tarifa_comissao_remuneracao_propria / trecho_ausente
    Dado que os fatos documentados do recorte são {"cobranca":"vedacao_tarifa_comissao_remuneracao_propria","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xi--cenario--cobranca-propria-autorizada-na-clausula-trecho-localizad--56fefcef31c5
  Cenário: cobranca_propria_autorizada_na_clausula / trecho_localizado
    Dado que os fatos documentados do recorte são {"cobranca":"cobranca_propria_autorizada_na_clausula","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xi--cenario--cobranca-propria-autorizada-na-clausula-trecho-de-outro--17d81566d5ce
  Cenário: cobranca_propria_autorizada_na_clausula / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"cobranca":"cobranca_propria_autorizada_na_clausula","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xi--cenario--cobranca-propria-autorizada-na-clausula-trecho-ausente--75c99008ae1d
  Cenário: cobranca_propria_autorizada_na_clausula / trecho_ausente
    Dado que os fatos documentados do recorte são {"cobranca":"cobranca_propria_autorizada_na_clausula","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xi--cenario--escopo-cobranca-incerto-trecho-localizado--f96cbb1bf250
  Cenário: escopo_cobranca_incerto / trecho_localizado
    Dado que os fatos documentados do recorte são {"cobranca":"escopo_cobranca_incerto","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xi--cenario--escopo-cobranca-incerto-trecho-de-outro-inciso--cd1441f4665a
  Cenário: escopo_cobranca_incerto / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"cobranca":"escopo_cobranca_incerto","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xi--cenario--escopo-cobranca-incerto-trecho-ausente--f2fd3bb450c3
  Cenário: escopo_cobranca_incerto / trecho_ausente
    Dado que os fatos documentados do recorte são {"cobranca":"escopo_cobranca_incerto","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
