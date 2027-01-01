# language: pt
@requirement_REQ-RC16-R40-XIII @rule_BR-RC16-R40 @rule_BR-RC16-art-8-inc-XIII-base
Funcionalidade: Cláusula XIII — Encerramento antecipado

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xiii--cenario--causas-e-consequencias-localizadas-trecho-localizado--b94f564383bf
  Cenário: causas_e_consequencias_localizadas / trecho_localizado
    Dado que os fatos documentados do recorte são {"encerramento":"causas_e_consequencias_localizadas","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xiii--cenario--causas-e-consequencias-localizadas-trecho-de-outro-incis--684af8df86f7
  Cenário: causas_e_consequencias_localizadas / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"encerramento":"causas_e_consequencias_localizadas","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xiii--cenario--causas-e-consequencias-localizadas-trecho-ausente--1fbf11e17727
  Cenário: causas_e_consequencias_localizadas / trecho_ausente
    Dado que os fatos documentados do recorte são {"encerramento":"causas_e_consequencias_localizadas","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xiii--cenario--causa-ou-consequencia-confirmadamente-omitida-trecho-loc--8317af03635a
  Cenário: causa_ou_consequencia_confirmadamente_omitida / trecho_localizado
    Dado que os fatos documentados do recorte são {"encerramento":"causa_ou_consequencia_confirmadamente_omitida","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xiii--cenario--causa-ou-consequencia-confirmadamente-omitida-trecho-de--e20ae37e82f6
  Cenário: causa_ou_consequencia_confirmadamente_omitida / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"encerramento":"causa_ou_consequencia_confirmadamente_omitida","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xiii--cenario--causa-ou-consequencia-confirmadamente-omitida-trecho-aus--582ebaa865dd
  Cenário: causa_ou_consequencia_confirmadamente_omitida / trecho_ausente
    Dado que os fatos documentados do recorte são {"encerramento":"causa_ou_consequencia_confirmadamente_omitida","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xiii--cenario--causas-ou-consequencias-incertas-trecho-localizado--b7bcebc0195d
  Cenário: causas_ou_consequencias_incertas / trecho_localizado
    Dado que os fatos documentados do recorte são {"encerramento":"causas_ou_consequencias_incertas","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xiii--cenario--causas-ou-consequencias-incertas-trecho-de-outro-inciso--3fd1c9a263ed
  Cenário: causas_ou_consequencias_incertas / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"encerramento":"causas_ou_consequencias_incertas","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xiii--cenario--causas-ou-consequencias-incertas-trecho-ausente--55b45de0482d
  Cenário: causas_ou_consequencias_incertas / trecho_ausente
    Dado que os fatos documentados do recorte são {"encerramento":"causas_ou_consequencias_incertas","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
