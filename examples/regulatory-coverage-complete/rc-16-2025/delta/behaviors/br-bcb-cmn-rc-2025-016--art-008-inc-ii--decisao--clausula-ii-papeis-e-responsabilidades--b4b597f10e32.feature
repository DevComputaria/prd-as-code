# language: pt
@requirement_REQ-RC16-R40-II @rule_BR-RC16-R40 @rule_BR-RC16-art-8-inc-II-base
Funcionalidade: Cláusula II — Papéis e responsabilidades

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-ii--cenario--papeis-e-deveres-informacao-compartilhamento-trecho-loca--499f92d035ac
  Cenário: papeis_e_deveres_informacao_compartilhamento / trecho_localizado
    Dado que os fatos documentados do recorte são {"responsabilidades":"papeis_e_deveres_informacao_compartilhamento","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-ii--cenario--papeis-e-deveres-informacao-compartilhamento-trecho-de-o--17fe58daa68b
  Cenário: papeis_e_deveres_informacao_compartilhamento / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"responsabilidades":"papeis_e_deveres_informacao_compartilhamento","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-ii--cenario--papeis-e-deveres-informacao-compartilhamento-trecho-ause--1e844ad35ae2
  Cenário: papeis_e_deveres_informacao_compartilhamento / trecho_ausente
    Dado que os fatos documentados do recorte são {"responsabilidades":"papeis_e_deveres_informacao_compartilhamento","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-ii--cenario--responsabilidade-atribuida-parte-errada-trecho-localizad--f69e3b0cad6b
  Cenário: responsabilidade_atribuida_parte_errada / trecho_localizado
    Dado que os fatos documentados do recorte são {"responsabilidades":"responsabilidade_atribuida_parte_errada","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-ii--cenario--responsabilidade-atribuida-parte-errada-trecho-de-outro--b8f2868aa761
  Cenário: responsabilidade_atribuida_parte_errada / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"responsabilidades":"responsabilidade_atribuida_parte_errada","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-ii--cenario--responsabilidade-atribuida-parte-errada-trecho-ausente--ce3432e47c5f
  Cenário: responsabilidade_atribuida_parte_errada / trecho_ausente
    Dado que os fatos documentados do recorte são {"responsabilidades":"responsabilidade_atribuida_parte_errada","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-ii--cenario--deveres-inconclusivos-trecho-localizado--58b31f49d61e
  Cenário: deveres_inconclusivos / trecho_localizado
    Dado que os fatos documentados do recorte são {"responsabilidades":"deveres_inconclusivos","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-ii--cenario--deveres-inconclusivos-trecho-de-outro-inciso--d11d3a661407
  Cenário: deveres_inconclusivos / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"responsabilidades":"deveres_inconclusivos","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-ii--cenario--deveres-inconclusivos-trecho-ausente--758a89dfa216
  Cenário: deveres_inconclusivos / trecho_ausente
    Dado que os fatos documentados do recorte são {"responsabilidades":"deveres_inconclusivos","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
