# language: pt
@requirement_REQ-RC16-R30 @rule_BR-RC16-R30 @rule_BR-RC16-art-6-inc-VI-base
Funcionalidade: Revisar nomenclatura da tomadora

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-vi--cenario--sem-indicio-documentado-avaliacao-documentada--192b2d7e46fa
  Cenário: sem_indicio_documentado / avaliacao_documentada
    Dado que os fatos documentados do recorte são {"nomenclatura":"sem_indicio_documentado","fundamento":"avaliacao_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-vi--cenario--sem-indicio-documentado-excecao-alegada-sem-regra-confir--3e715629906b
  Cenário: sem_indicio_documentado / excecao_alegada_sem_regra_confirmadamente
    Dado que os fatos documentados do recorte são {"nomenclatura":"sem_indicio_documentado","fundamento":"excecao_alegada_sem_regra_confirmadamente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-vi--cenario--sem-indicio-documentado-evidencia-insuficiente--545c67fff72b
  Cenário: sem_indicio_documentado / evidencia_insuficiente
    Dado que os fatos documentados do recorte são {"nomenclatura":"sem_indicio_documentado","fundamento":"evidencia_insuficiente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-vi--cenario--indicio-revisor-identificado-avaliacao-documentada--4f1ef16e2698
  Cenário: indicio_revisor_identificado / avaliacao_documentada
    Dado que os fatos documentados do recorte são {"nomenclatura":"indicio_revisor_identificado","fundamento":"avaliacao_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-vi--cenario--indicio-revisor-identificado-excecao-alegada-sem-regra-c--5b2eddb337a0
  Cenário: indicio_revisor_identificado / excecao_alegada_sem_regra_confirmadamente
    Dado que os fatos documentados do recorte são {"nomenclatura":"indicio_revisor_identificado","fundamento":"excecao_alegada_sem_regra_confirmadamente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-vi--cenario--indicio-revisor-identificado-evidencia-insuficiente--e81ba2bfbfa1
  Cenário: indicio_revisor_identificado / evidencia_insuficiente
    Dado que os fatos documentados do recorte são {"nomenclatura":"indicio_revisor_identificado","fundamento":"evidencia_insuficiente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-vi--cenario--similaridade-indeterminada-avaliacao-documentada--d8fb5c143a9c
  Cenário: similaridade_indeterminada / avaliacao_documentada
    Dado que os fatos documentados do recorte são {"nomenclatura":"similaridade_indeterminada","fundamento":"avaliacao_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-vi--cenario--similaridade-indeterminada-excecao-alegada-sem-regra-con--169f87eda77a
  Cenário: similaridade_indeterminada / excecao_alegada_sem_regra_confirmadamente
    Dado que os fatos documentados do recorte são {"nomenclatura":"similaridade_indeterminada","fundamento":"excecao_alegada_sem_regra_confirmadamente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-006-inc-vi--cenario--similaridade-indeterminada-evidencia-insuficiente--1499f30e090e
  Cenário: similaridade_indeterminada / evidencia_insuficiente
    Dado que os fatos documentados do recorte são {"nomenclatura":"similaridade_indeterminada","fundamento":"evidencia_insuficiente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
