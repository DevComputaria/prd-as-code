# language: pt
@requirement_REQ-RC16-R40-III @rule_BR-RC16-R40 @rule_BR-RC16-art-8-inc-III-base
Funcionalidade: Cláusula III — Remuneração entre partes

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-iii--cenario--remuneracao-entre-partes-trecho-localizado--d427e1eec687
  Cenário: remuneracao_entre_partes / trecho_localizado
    Dado que os fatos documentados do recorte são {"remuneracao":"remuneracao_entre_partes","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-iii--cenario--remuneracao-entre-partes-trecho-de-outro-inciso--a94d773cb241
  Cenário: remuneracao_entre_partes / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"remuneracao":"remuneracao_entre_partes","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-iii--cenario--remuneracao-entre-partes-trecho-ausente--ae77b90d53dc
  Cenário: remuneracao_entre_partes / trecho_ausente
    Dado que os fatos documentados do recorte são {"remuneracao":"remuneracao_entre_partes","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-iii--cenario--apenas-tarifa-cliente-trecho-localizado--1cd108a8929a
  Cenário: apenas_tarifa_cliente / trecho_localizado
    Dado que os fatos documentados do recorte são {"remuneracao":"apenas_tarifa_cliente","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-iii--cenario--apenas-tarifa-cliente-trecho-de-outro-inciso--01706161c49b
  Cenário: apenas_tarifa_cliente / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"remuneracao":"apenas_tarifa_cliente","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-iii--cenario--apenas-tarifa-cliente-trecho-ausente--927debcf4c73
  Cenário: apenas_tarifa_cliente / trecho_ausente
    Dado que os fatos documentados do recorte são {"remuneracao":"apenas_tarifa_cliente","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-iii--cenario--tipo-remuneracao-incerto-trecho-localizado--196382b8f55d
  Cenário: tipo_remuneracao_incerto / trecho_localizado
    Dado que os fatos documentados do recorte são {"remuneracao":"tipo_remuneracao_incerto","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-iii--cenario--tipo-remuneracao-incerto-trecho-de-outro-inciso--648887292a4c
  Cenário: tipo_remuneracao_incerto / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"remuneracao":"tipo_remuneracao_incerto","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-iii--cenario--tipo-remuneracao-incerto-trecho-ausente--d83740e5c70e
  Cenário: tipo_remuneracao_incerto / trecho_ausente
    Dado que os fatos documentados do recorte são {"remuneracao":"tipo_remuneracao_incerto","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
