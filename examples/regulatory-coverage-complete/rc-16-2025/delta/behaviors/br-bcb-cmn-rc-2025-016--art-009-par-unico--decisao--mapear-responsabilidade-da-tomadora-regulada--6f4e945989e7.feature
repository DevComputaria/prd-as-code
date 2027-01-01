# language: pt
@requirement_REQ-RC16-R50 @rule_BR-RC16-R50 @rule_BR-RC16-art-9-par-unico-base
Funcionalidade: Mapear responsabilidade da tomadora regulada

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-par-unico--cenario--tomadora-autorizada-documentada-responsabilidades-justif--d1c46795fc25
  Cenário: tomadora_autorizada_documentada / responsabilidades_justificadas
    Dado que os fatos documentados do recorte são {"autorizacao":"tomadora_autorizada_documentada","responsabilidades":"responsabilidades_justificadas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-par-unico--cenario--tomadora-autorizada-documentada-responsabilidades-replic--6b7c6ba61240
  Cenário: tomadora_autorizada_documentada / responsabilidades_replicadas_sem_justificativa
    Dado que os fatos documentados do recorte são {"autorizacao":"tomadora_autorizada_documentada","responsabilidades":"responsabilidades_replicadas_sem_justificativa"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-par-unico--cenario--tomadora-autorizada-documentada-responsabilidades-nao-av--7d0b704e81f6
  Cenário: tomadora_autorizada_documentada / responsabilidades_nao_avaliadas
    Dado que os fatos documentados do recorte são {"autorizacao":"tomadora_autorizada_documentada","responsabilidades":"responsabilidades_nao_avaliadas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-par-unico--cenario--autorizacao-atribuida-instituicao-errada-responsabilidad--cd8cc232ecb5
  Cenário: autorizacao_atribuida_instituicao_errada / responsabilidades_justificadas
    Dado que os fatos documentados do recorte são {"autorizacao":"autorizacao_atribuida_instituicao_errada","responsabilidades":"responsabilidades_justificadas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-par-unico--cenario--autorizacao-atribuida-instituicao-errada-responsabilidad--e2106e0769ad
  Cenário: autorizacao_atribuida_instituicao_errada / responsabilidades_replicadas_sem_justificativa
    Dado que os fatos documentados do recorte são {"autorizacao":"autorizacao_atribuida_instituicao_errada","responsabilidades":"responsabilidades_replicadas_sem_justificativa"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-par-unico--cenario--autorizacao-atribuida-instituicao-errada-responsabilidad--332938a636c4
  Cenário: autorizacao_atribuida_instituicao_errada / responsabilidades_nao_avaliadas
    Dado que os fatos documentados do recorte são {"autorizacao":"autorizacao_atribuida_instituicao_errada","responsabilidades":"responsabilidades_nao_avaliadas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-par-unico--cenario--autorizacao-incerta-responsabilidades-justificadas--046a7f5a17b8
  Cenário: autorizacao_incerta / responsabilidades_justificadas
    Dado que os fatos documentados do recorte são {"autorizacao":"autorizacao_incerta","responsabilidades":"responsabilidades_justificadas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-par-unico--cenario--autorizacao-incerta-responsabilidades-replicadas-sem-jus--b4829bdcc686
  Cenário: autorizacao_incerta / responsabilidades_replicadas_sem_justificativa
    Dado que os fatos documentados do recorte são {"autorizacao":"autorizacao_incerta","responsabilidades":"responsabilidades_replicadas_sem_justificativa"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-par-unico--cenario--autorizacao-incerta-responsabilidades-nao-avaliadas--f3740c24f5d7
  Cenário: autorizacao_incerta / responsabilidades_nao_avaliadas
    Dado que os fatos documentados do recorte são {"autorizacao":"autorizacao_incerta","responsabilidades":"responsabilidades_nao_avaliadas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
