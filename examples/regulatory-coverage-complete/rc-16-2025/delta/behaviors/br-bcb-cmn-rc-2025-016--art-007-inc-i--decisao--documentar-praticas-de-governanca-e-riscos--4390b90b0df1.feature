# language: pt
@requirement_REQ-RC16-R33 @rule_BR-RC16-R33 @rule_BR-RC16-art-7-inc-I-base
Funcionalidade: Documentar práticas de governança e riscos

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-inc-i--cenario--risco-identificado-pratica-ou-decisao-vinculada--e006849e558e
  Cenário: risco_identificado / pratica_ou_decisao_vinculada
    Dado que os fatos documentados do recorte são {"exposicao":"risco_identificado","pratica":"pratica_ou_decisao_vinculada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-inc-i--cenario--risco-identificado-vinculo-ausente-confirmado--faf070e5f07f
  Cenário: risco_identificado / vinculo_ausente_confirmado
    Dado que os fatos documentados do recorte são {"exposicao":"risco_identificado","pratica":"vinculo_ausente_confirmado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-inc-i--cenario--risco-identificado-vinculo-nao-verificado--9ec4ac3eb3af
  Cenário: risco_identificado / vinculo_nao_verificado
    Dado que os fatos documentados do recorte são {"exposicao":"risco_identificado","pratica":"vinculo_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-inc-i--cenario--risco-trocado-no-registro-pratica-ou-decisao-vinculada--fda483a97e63
  Cenário: risco_trocado_no_registro / pratica_ou_decisao_vinculada
    Dado que os fatos documentados do recorte são {"exposicao":"risco_trocado_no_registro","pratica":"pratica_ou_decisao_vinculada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-inc-i--cenario--risco-trocado-no-registro-vinculo-ausente-confirmado--7f2a407b76bb
  Cenário: risco_trocado_no_registro / vinculo_ausente_confirmado
    Dado que os fatos documentados do recorte são {"exposicao":"risco_trocado_no_registro","pratica":"vinculo_ausente_confirmado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-inc-i--cenario--risco-trocado-no-registro-vinculo-nao-verificado--2d7d2d7192a5
  Cenário: risco_trocado_no_registro / vinculo_nao_verificado
    Dado que os fatos documentados do recorte são {"exposicao":"risco_trocado_no_registro","pratica":"vinculo_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-inc-i--cenario--risco-nao-documentado-pratica-ou-decisao-vinculada--3598eddab7a9
  Cenário: risco_nao_documentado / pratica_ou_decisao_vinculada
    Dado que os fatos documentados do recorte são {"exposicao":"risco_nao_documentado","pratica":"pratica_ou_decisao_vinculada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-inc-i--cenario--risco-nao-documentado-vinculo-ausente-confirmado--1c01e847c8b8
  Cenário: risco_nao_documentado / vinculo_ausente_confirmado
    Dado que os fatos documentados do recorte são {"exposicao":"risco_nao_documentado","pratica":"vinculo_ausente_confirmado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-007-inc-i--cenario--risco-nao-documentado-vinculo-nao-verificado--74ed6d07ed98
  Cenário: risco_nao_documentado / vinculo_nao_verificado
    Dado que os fatos documentados do recorte são {"exposicao":"risco_nao_documentado","pratica":"vinculo_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
