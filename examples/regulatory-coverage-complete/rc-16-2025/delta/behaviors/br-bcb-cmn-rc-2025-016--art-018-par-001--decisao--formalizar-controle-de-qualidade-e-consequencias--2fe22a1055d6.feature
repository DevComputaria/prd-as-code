# language: pt
@requirement_REQ-RC16-R70 @rule_BR-RC16-R70 @rule_BR-RC16-art-18-par-1-base @rule_BR-RC16-art-18-par-1-formalize @rule_BR-RC16-art-18-par-1-measures
Funcionalidade: Formalizar controle de qualidade e consequências

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-018-par-001--cenario--clausula-condicao-alcada-registradas-evidencia-e-tratame--44e5f42628df
  Cenário: clausula_condicao_alcada_registradas / evidencia_e_tratamento_registrados
    Dado que os fatos documentados do recorte são {"medida":"clausula_condicao_alcada_registradas","irregularidade":"evidencia_e_tratamento_registrados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-018-par-001--cenario--clausula-condicao-alcada-registradas-irregularidade-conf--ed1e695081dc
  Cenário: clausula_condicao_alcada_registradas / irregularidade_confirmada_sem_tratamento
    Dado que os fatos documentados do recorte são {"medida":"clausula_condicao_alcada_registradas","irregularidade":"irregularidade_confirmada_sem_tratamento"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-018-par-001--cenario--clausula-condicao-alcada-registradas-gravidade-ou-eviden--d6bfbea25b7e
  Cenário: clausula_condicao_alcada_registradas / gravidade_ou_evidencia_incerta
    Dado que os fatos documentados do recorte são {"medida":"clausula_condicao_alcada_registradas","irregularidade":"gravidade_ou_evidencia_incerta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-018-par-001--cenario--suspensao-ou-encerramento-sem-autorizacao-registrados-ev--50a2835061c7
  Cenário: suspensao_ou_encerramento_sem_autorizacao_registrados / evidencia_e_tratamento_registrados
    Dado que os fatos documentados do recorte são {"medida":"suspensao_ou_encerramento_sem_autorizacao_registrados","irregularidade":"evidencia_e_tratamento_registrados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-018-par-001--cenario--suspensao-ou-encerramento-sem-autorizacao-registrados-ir--41ff9686753c
  Cenário: suspensao_ou_encerramento_sem_autorizacao_registrados / irregularidade_confirmada_sem_tratamento
    Dado que os fatos documentados do recorte são {"medida":"suspensao_ou_encerramento_sem_autorizacao_registrados","irregularidade":"irregularidade_confirmada_sem_tratamento"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-018-par-001--cenario--suspensao-ou-encerramento-sem-autorizacao-registrados-gr--2a48d8285716
  Cenário: suspensao_ou_encerramento_sem_autorizacao_registrados / gravidade_ou_evidencia_incerta
    Dado que os fatos documentados do recorte são {"medida":"suspensao_ou_encerramento_sem_autorizacao_registrados","irregularidade":"gravidade_ou_evidencia_incerta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-018-par-001--cenario--medida-nao-documentada-evidencia-e-tratamento-registrado--2e1c40d20749
  Cenário: medida_nao_documentada / evidencia_e_tratamento_registrados
    Dado que os fatos documentados do recorte são {"medida":"medida_nao_documentada","irregularidade":"evidencia_e_tratamento_registrados"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-018-par-001--cenario--medida-nao-documentada-irregularidade-confirmada-sem-tra--b3d8b0f0f20d
  Cenário: medida_nao_documentada / irregularidade_confirmada_sem_tratamento
    Dado que os fatos documentados do recorte são {"medida":"medida_nao_documentada","irregularidade":"irregularidade_confirmada_sem_tratamento"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-018-par-001--cenario--medida-nao-documentada-gravidade-ou-evidencia-incerta--2c3252385088
  Cenário: medida_nao_documentada / gravidade_ou_evidencia_incerta
    Dado que os fatos documentados do recorte são {"medida":"medida_nao_documentada","irregularidade":"gravidade_ou_evidencia_incerta"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
