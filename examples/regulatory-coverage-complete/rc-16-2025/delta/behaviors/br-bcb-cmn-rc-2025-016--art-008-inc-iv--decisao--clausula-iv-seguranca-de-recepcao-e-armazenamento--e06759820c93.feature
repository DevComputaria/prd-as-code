# language: pt
@requirement_REQ-RC16-R40-IV @rule_BR-RC16-R40 @rule_BR-RC16-art-8-inc-IV-base
Funcionalidade: Cláusula IV — Segurança de recepção e armazenamento

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-iv--cenario--dados-servicos-e-clientes-recepcao-armazenamento-trecho--3bf9d6ae0e79
  Cenário: dados_servicos_e_clientes_recepcao_armazenamento / trecho_localizado
    Dado que os fatos documentados do recorte são {"dados_e_medidas":"dados_servicos_e_clientes_recepcao_armazenamento","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-iv--cenario--dados-servicos-e-clientes-recepcao-armazenamento-trecho--6fa43f93467e
  Cenário: dados_servicos_e_clientes_recepcao_armazenamento / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"dados_e_medidas":"dados_servicos_e_clientes_recepcao_armazenamento","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-iv--cenario--dados-servicos-e-clientes-recepcao-armazenamento-trecho--1997b345dd92
  Cenário: dados_servicos_e_clientes_recepcao_armazenamento / trecho_ausente
    Dado que os fatos documentados do recorte são {"dados_e_medidas":"dados_servicos_e_clientes_recepcao_armazenamento","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-iv--cenario--classe-ou-etapa-confirmadamente-omitida-trecho-localizad--5a7a014972cf
  Cenário: classe_ou_etapa_confirmadamente_omitida / trecho_localizado
    Dado que os fatos documentados do recorte são {"dados_e_medidas":"classe_ou_etapa_confirmadamente_omitida","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-iv--cenario--classe-ou-etapa-confirmadamente-omitida-trecho-de-outro--12526490ec43
  Cenário: classe_ou_etapa_confirmadamente_omitida / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"dados_e_medidas":"classe_ou_etapa_confirmadamente_omitida","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-iv--cenario--classe-ou-etapa-confirmadamente-omitida-trecho-ausente--2ff095e8b68c
  Cenário: classe_ou_etapa_confirmadamente_omitida / trecho_ausente
    Dado que os fatos documentados do recorte são {"dados_e_medidas":"classe_ou_etapa_confirmadamente_omitida","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-iv--cenario--medidas-inconclusivas-trecho-localizado--cd6514da5d5b
  Cenário: medidas_inconclusivas / trecho_localizado
    Dado que os fatos documentados do recorte são {"dados_e_medidas":"medidas_inconclusivas","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-iv--cenario--medidas-inconclusivas-trecho-de-outro-inciso--39dcb226841a
  Cenário: medidas_inconclusivas / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"dados_e_medidas":"medidas_inconclusivas","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-iv--cenario--medidas-inconclusivas-trecho-ausente--894b66ef82fd
  Cenário: medidas_inconclusivas / trecho_ausente
    Dado que os fatos documentados do recorte são {"dados_e_medidas":"medidas_inconclusivas","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
