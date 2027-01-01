# language: pt
@requirement_REQ-RC16-R71 @rule_BR-RC16-R71 @rule_BR-RC16-art-18-par-2-base
Funcionalidade: Vincular indicadores aos critérios de contratação

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-018-par-002--cenario--indicador-ou-medida-vinculado-criterio-vigente-sem-mudan--472c64e06c6f
  Cenário: indicador_ou_medida_vinculado_criterio_vigente / sem_mudanca_ou_revisao_vinculo_registrada
    Dado que os fatos documentados do recorte são {"criterio":"indicador_ou_medida_vinculado_criterio_vigente","contrato":"sem_mudanca_ou_revisao_vinculo_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-018-par-002--cenario--indicador-ou-medida-vinculado-criterio-vigente-mudanca-c--f20c8c7d6066
  Cenário: indicador_ou_medida_vinculado_criterio_vigente / mudanca_confirmada_sem_revisao
    Dado que os fatos documentados do recorte são {"criterio":"indicador_ou_medida_vinculado_criterio_vigente","contrato":"mudanca_confirmada_sem_revisao"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-018-par-002--cenario--indicador-ou-medida-vinculado-criterio-vigente-mudanca-n--d628e0c0c9b0
  Cenário: indicador_ou_medida_vinculado_criterio_vigente / mudanca_nao_verificada
    Dado que os fatos documentados do recorte são {"criterio":"indicador_ou_medida_vinculado_criterio_vigente","contrato":"mudanca_nao_verificada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-018-par-002--cenario--vinculo-criterio-obsoleto-sem-mudanca-ou-revisao-vinculo--9a120d21584e
  Cenário: vinculo_criterio_obsoleto / sem_mudanca_ou_revisao_vinculo_registrada
    Dado que os fatos documentados do recorte são {"criterio":"vinculo_criterio_obsoleto","contrato":"sem_mudanca_ou_revisao_vinculo_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-018-par-002--cenario--vinculo-criterio-obsoleto-mudanca-confirmada-sem-revisao--18e7babdec20
  Cenário: vinculo_criterio_obsoleto / mudanca_confirmada_sem_revisao
    Dado que os fatos documentados do recorte são {"criterio":"vinculo_criterio_obsoleto","contrato":"mudanca_confirmada_sem_revisao"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-018-par-002--cenario--vinculo-criterio-obsoleto-mudanca-nao-verificada--8b8512d1eadd
  Cenário: vinculo_criterio_obsoleto / mudanca_nao_verificada
    Dado que os fatos documentados do recorte são {"criterio":"vinculo_criterio_obsoleto","contrato":"mudanca_nao_verificada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-018-par-002--cenario--vinculo-nao-documentado-sem-mudanca-ou-revisao-vinculo-r--ea46063b2c8c
  Cenário: vinculo_nao_documentado / sem_mudanca_ou_revisao_vinculo_registrada
    Dado que os fatos documentados do recorte são {"criterio":"vinculo_nao_documentado","contrato":"sem_mudanca_ou_revisao_vinculo_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-018-par-002--cenario--vinculo-nao-documentado-mudanca-confirmada-sem-revisao--946437d8282e
  Cenário: vinculo_nao_documentado / mudanca_confirmada_sem_revisao
    Dado que os fatos documentados do recorte são {"criterio":"vinculo_nao_documentado","contrato":"mudanca_confirmada_sem_revisao"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-018-par-002--cenario--vinculo-nao-documentado-mudanca-nao-verificada--e4fc70ac8eb4
  Cenário: vinculo_nao_documentado / mudanca_nao_verificada
    Dado que os fatos documentados do recorte são {"criterio":"vinculo_nao_documentado","contrato":"mudanca_nao_verificada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
