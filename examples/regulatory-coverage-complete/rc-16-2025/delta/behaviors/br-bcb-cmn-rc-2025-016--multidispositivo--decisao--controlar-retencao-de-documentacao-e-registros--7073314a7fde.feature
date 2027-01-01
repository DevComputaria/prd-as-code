# language: pt
@requirement_REQ-RC16-R75 @rule_BR-RC16-R75 @rule_BR-RC16-art-21-caput-base @rule_BR-RC16-art-21-inc-I-base @rule_BR-RC16-art-21-inc-I-al-a-base @rule_BR-RC16-art-21-inc-I-al-b-base @rule_BR-RC16-art-21-inc-II-base
Funcionalidade: Controlar retenção de documentação e registros

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--contrato-procedimento-ou-mecanismo-classificado-extincao--a51c896203a7
  Cenário: contrato_procedimento_ou_mecanismo_classificado / extincao_ou_aplicacao_comprovada
    Dado que os fatos documentados do recorte são {"classe":"contrato_procedimento_ou_mecanismo_classificado","evento":"extincao_ou_aplicacao_comprovada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--contrato-procedimento-ou-mecanismo-classificado-prazo-ex--954c12f83cc0
  Cenário: contrato_procedimento_ou_mecanismo_classificado / prazo_expirado_sem_marco_confirmadamente
    Dado que os fatos documentados do recorte são {"classe":"contrato_procedimento_ou_mecanismo_classificado","evento":"prazo_expirado_sem_marco_confirmadamente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--contrato-procedimento-ou-mecanismo-classificado-evento-i--17b29b656841
  Cenário: contrato_procedimento_ou_mecanismo_classificado / evento_incompleto
    Dado que os fatos documentados do recorte são {"classe":"contrato_procedimento_ou_mecanismo_classificado","evento":"evento_incompleto"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--prazo-classe-trocado-confirmado-extincao-ou-aplicacao-co--f37ad65f52b4
  Cenário: prazo_classe_trocado_confirmado / extincao_ou_aplicacao_comprovada
    Dado que os fatos documentados do recorte são {"classe":"prazo_classe_trocado_confirmado","evento":"extincao_ou_aplicacao_comprovada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--prazo-classe-trocado-confirmado-prazo-expirado-sem-marco--8eb0e23c18d9
  Cenário: prazo_classe_trocado_confirmado / prazo_expirado_sem_marco_confirmadamente
    Dado que os fatos documentados do recorte são {"classe":"prazo_classe_trocado_confirmado","evento":"prazo_expirado_sem_marco_confirmadamente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--prazo-classe-trocado-confirmado-evento-incompleto--a86621117b32
  Cenário: prazo_classe_trocado_confirmado / evento_incompleto
    Dado que os fatos documentados do recorte são {"classe":"prazo_classe_trocado_confirmado","evento":"evento_incompleto"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--classe-desconhecida-extincao-ou-aplicacao-comprovada--11371feb5c06
  Cenário: classe_desconhecida / extincao_ou_aplicacao_comprovada
    Dado que os fatos documentados do recorte são {"classe":"classe_desconhecida","evento":"extincao_ou_aplicacao_comprovada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--classe-desconhecida-prazo-expirado-sem-marco-confirmadam--5567de01fab3
  Cenário: classe_desconhecida / prazo_expirado_sem_marco_confirmadamente
    Dado que os fatos documentados do recorte são {"classe":"classe_desconhecida","evento":"prazo_expirado_sem_marco_confirmadamente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--classe-desconhecida-evento-incompleto--023f4b92b229
  Cenário: classe_desconhecida / evento_incompleto
    Dado que os fatos documentados do recorte são {"classe":"classe_desconhecida","evento":"evento_incompleto"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
