# language: pt
@requirement_REQ-RC16-R55 @rule_BR-RC16-R55 @rule_BR-RC16-art-11-caput-base
Funcionalidade: Registrar mecanismos de cooperação

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-011-caput--cenario--politica-e-controle-vinculados-exercicio-registrado--8adaa0cb988b
  Cenário: politica_e_controle_vinculados / exercicio_registrado
    Dado que os fatos documentados do recorte são {"mecanismo":"politica_e_controle_vinculados","cooperacao":"exercicio_registrado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-011-caput--cenario--politica-e-controle-vinculados-falha-cooperacao-registra--3437278fd4c4
  Cenário: politica_e_controle_vinculados / falha_cooperacao_registrada
    Dado que os fatos documentados do recorte são {"mecanismo":"politica_e_controle_vinculados","cooperacao":"falha_cooperacao_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-011-caput--cenario--politica-e-controle-vinculados-exercicio-nao-verificado--df912308cde9
  Cenário: politica_e_controle_vinculados / exercicio_nao_verificado
    Dado que os fatos documentados do recorte são {"mecanismo":"politica_e_controle_vinculados","cooperacao":"exercicio_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-011-caput--cenario--controle-incorreto-confirmado-exercicio-registrado--e8366c1f0dc3
  Cenário: controle_incorreto_confirmado / exercicio_registrado
    Dado que os fatos documentados do recorte são {"mecanismo":"controle_incorreto_confirmado","cooperacao":"exercicio_registrado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-011-caput--cenario--controle-incorreto-confirmado-falha-cooperacao-registrad--faaf86186cef
  Cenário: controle_incorreto_confirmado / falha_cooperacao_registrada
    Dado que os fatos documentados do recorte são {"mecanismo":"controle_incorreto_confirmado","cooperacao":"falha_cooperacao_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-011-caput--cenario--controle-incorreto-confirmado-exercicio-nao-verificado--97fe3649b6c7
  Cenário: controle_incorreto_confirmado / exercicio_nao_verificado
    Dado que os fatos documentados do recorte são {"mecanismo":"controle_incorreto_confirmado","cooperacao":"exercicio_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-011-caput--cenario--mecanismo-nao-documentado-exercicio-registrado--0c4c0f94c050
  Cenário: mecanismo_nao_documentado / exercicio_registrado
    Dado que os fatos documentados do recorte são {"mecanismo":"mecanismo_nao_documentado","cooperacao":"exercicio_registrado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-011-caput--cenario--mecanismo-nao-documentado-falha-cooperacao-registrada--71e51778411b
  Cenário: mecanismo_nao_documentado / falha_cooperacao_registrada
    Dado que os fatos documentados do recorte são {"mecanismo":"mecanismo_nao_documentado","cooperacao":"falha_cooperacao_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-011-caput--cenario--mecanismo-nao-documentado-exercicio-nao-verificado--5a189876522f
  Cenário: mecanismo_nao_documentado / exercicio_nao_verificado
    Dado que os fatos documentados do recorte são {"mecanismo":"mecanismo_nao_documentado","cooperacao":"exercicio_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
