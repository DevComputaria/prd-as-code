# language: pt
@requirement_REQ-RC16-R40-V @rule_BR-RC16-R40 @rule_BR-RC16-art-8-inc-V-base @rule_BR-RC16-art-8-inc-V-al-a-base @rule_BR-RC16-art-8-inc-V-al-b-base @rule_BR-RC16-art-8-inc-V-al-c-base
Funcionalidade: Cláusula V — Acesso da prestadora a informações

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--alinea-a-b-c-avaliadas-separadamente-trecho-localizado--60e329cf582d
  Cenário: alinea_a_b_c_avaliadas_separadamente / trecho_localizado
    Dado que os fatos documentados do recorte são {"acessos":"alinea_a_b_c_avaliadas_separadamente","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--alinea-a-b-c-avaliadas-separadamente-trecho-de-outro-inc--a8052c24c0a7
  Cenário: alinea_a_b_c_avaliadas_separadamente / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"acessos":"alinea_a_b_c_avaliadas_separadamente","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--alinea-a-b-c-avaliadas-separadamente-trecho-ausente--35ba95596dae
  Cenário: alinea_a_b_c_avaliadas_separadamente / trecho_ausente
    Dado que os fatos documentados do recorte são {"acessos":"alinea_a_b_c_avaliadas_separadamente","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--alinea-confirmadamente-omitida-trecho-localizado--31c2baa62223
  Cenário: alinea_confirmadamente_omitida / trecho_localizado
    Dado que os fatos documentados do recorte são {"acessos":"alinea_confirmadamente_omitida","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--alinea-confirmadamente-omitida-trecho-de-outro-inciso--d3728c8ba048
  Cenário: alinea_confirmadamente_omitida / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"acessos":"alinea_confirmadamente_omitida","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--alinea-confirmadamente-omitida-trecho-ausente--ab34324fc5e0
  Cenário: alinea_confirmadamente_omitida / trecho_ausente
    Dado que os fatos documentados do recorte são {"acessos":"alinea_confirmadamente_omitida","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--condicao-certificacao-relatorio-incerta-trecho-localizad--4f419044032a
  Cenário: condicao_certificacao_relatorio_incerta / trecho_localizado
    Dado que os fatos documentados do recorte são {"acessos":"condicao_certificacao_relatorio_incerta","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--condicao-certificacao-relatorio-incerta-trecho-de-outro--4c9df3349809
  Cenário: condicao_certificacao_relatorio_incerta / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"acessos":"condicao_certificacao_relatorio_incerta","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--condicao-certificacao-relatorio-incerta-trecho-ausente--5aaa6933a346
  Cenário: condicao_certificacao_relatorio_incerta / trecho_ausente
    Dado que os fatos documentados do recorte são {"acessos":"condicao_certificacao_relatorio_incerta","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
