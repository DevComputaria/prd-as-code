# language: pt
@requirement_REQ-RC16-R41 @rule_BR-RC16-R41 @rule_BR-RC16-art-8-par-1-base
Funcionalidade: Controlar objeto de atendimento contratual

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-001--cenario--objeto-sem-atendimento-em-nome-documentado-trecho-locali--cb570de1466f
  Cenário: objeto_sem_atendimento_em_nome_documentado / trecho_localizado
    Dado que os fatos documentados do recorte são {"atendimento":"objeto_sem_atendimento_em_nome_documentado","objeto":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-001--cenario--objeto-sem-atendimento-em-nome-documentado-trecho-contra--ec7de17acdae
  Cenário: objeto_sem_atendimento_em_nome_documentado / trecho_contradiz_classificacao
    Dado que os fatos documentados do recorte são {"atendimento":"objeto_sem_atendimento_em_nome_documentado","objeto":"trecho_contradiz_classificacao"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-001--cenario--objeto-sem-atendimento-em-nome-documentado-trecho-ausent--e0f4ff4f67b0
  Cenário: objeto_sem_atendimento_em_nome_documentado / trecho_ausente
    Dado que os fatos documentados do recorte são {"atendimento":"objeto_sem_atendimento_em_nome_documentado","objeto":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-001--cenario--atendimento-correspondente-identificado-trecho-localizad--eb34634b54c2
  Cenário: atendimento_correspondente_identificado / trecho_localizado
    Dado que os fatos documentados do recorte são {"atendimento":"atendimento_correspondente_identificado","objeto":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-001--cenario--atendimento-correspondente-identificado-trecho-contradiz--368064856a61
  Cenário: atendimento_correspondente_identificado / trecho_contradiz_classificacao
    Dado que os fatos documentados do recorte são {"atendimento":"atendimento_correspondente_identificado","objeto":"trecho_contradiz_classificacao"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-001--cenario--atendimento-correspondente-identificado-trecho-ausente--526e39cd6be0
  Cenário: atendimento_correspondente_identificado / trecho_ausente
    Dado que os fatos documentados do recorte são {"atendimento":"atendimento_correspondente_identificado","objeto":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-001--cenario--atuacao-em-nome-incerta-trecho-localizado--c896adc4ae13
  Cenário: atuacao_em_nome_incerta / trecho_localizado
    Dado que os fatos documentados do recorte são {"atendimento":"atuacao_em_nome_incerta","objeto":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-001--cenario--atuacao-em-nome-incerta-trecho-contradiz-classificacao--3e700417c6a8
  Cenário: atuacao_em_nome_incerta / trecho_contradiz_classificacao
    Dado que os fatos documentados do recorte são {"atendimento":"atuacao_em_nome_incerta","objeto":"trecho_contradiz_classificacao"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-par-001--cenario--atuacao-em-nome-incerta-trecho-ausente--1aee7c1ab347
  Cenário: atuacao_em_nome_incerta / trecho_ausente
    Dado que os fatos documentados do recorte são {"atendimento":"atuacao_em_nome_incerta","objeto":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
