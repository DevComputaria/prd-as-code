# language: pt
@requirement_REQ-RC16-R40-XV @rule_BR-RC16-R40 @rule_BR-RC16-art-8-inc-XV-base @rule_BR-RC16-art-8-inc-XV-embedded
Funcionalidade: Cláusula XV — Vedação de subcontratação de serviços do art. 4º

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xv--cenario--vedacao-servicos-art4-trecho-localizado--786371123310
  Cenário: vedacao_servicos_art4 / trecho_localizado
    Dado que os fatos documentados do recorte são {"subcontratacao":"vedacao_servicos_art4","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xv--cenario--vedacao-servicos-art4-trecho-de-outro-inciso--fe89b31c701a
  Cenário: vedacao_servicos_art4 / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"subcontratacao":"vedacao_servicos_art4","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xv--cenario--vedacao-servicos-art4-trecho-ausente--7033a8840d4e
  Cenário: vedacao_servicos_art4 / trecho_ausente
    Dado que os fatos documentados do recorte são {"subcontratacao":"vedacao_servicos_art4","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xv--cenario--subcontratacao-servicos-art4-autorizada-trecho-localizad--f6eb9795f51f
  Cenário: subcontratacao_servicos_art4_autorizada / trecho_localizado
    Dado que os fatos documentados do recorte são {"subcontratacao":"subcontratacao_servicos_art4_autorizada","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xv--cenario--subcontratacao-servicos-art4-autorizada-trecho-de-outro--9525abdbd1d5
  Cenário: subcontratacao_servicos_art4_autorizada / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"subcontratacao":"subcontratacao_servicos_art4_autorizada","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xv--cenario--subcontratacao-servicos-art4-autorizada-trecho-ausente--71ca4b8f7fe4
  Cenário: subcontratacao_servicos_art4_autorizada / trecho_ausente
    Dado que os fatos documentados do recorte são {"subcontratacao":"subcontratacao_servicos_art4_autorizada","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xv--cenario--distincao-processamento-incerta-trecho-localizado--814af5d4cb50
  Cenário: distincao_processamento_incerta / trecho_localizado
    Dado que os fatos documentados do recorte são {"subcontratacao":"distincao_processamento_incerta","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xv--cenario--distincao-processamento-incerta-trecho-de-outro-inciso--786e5f9c65d5
  Cenário: distincao_processamento_incerta / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"subcontratacao":"distincao_processamento_incerta","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xv--cenario--distincao-processamento-incerta-trecho-ausente--4166db307305
  Cenário: distincao_processamento_incerta / trecho_ausente
    Dado que os fatos documentados do recorte são {"subcontratacao":"distincao_processamento_incerta","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
