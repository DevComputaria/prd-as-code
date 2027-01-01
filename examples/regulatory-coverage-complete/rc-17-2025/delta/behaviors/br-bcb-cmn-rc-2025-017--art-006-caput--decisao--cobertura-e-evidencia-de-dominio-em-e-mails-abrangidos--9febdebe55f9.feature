# language: pt
@requirement_REQ-RC17-art-6-caput-email-CONSTRAINT @rule_BR-RC17-art-6-caput-email
Funcionalidade: Cobertura e evidência de domínio em e-mails abrangidos

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-006-caput--cenario--e-mail-identificado-com-evidencia-de-dominio-proprio--3537d20092c0
  Cenário: E-mail identificado com evidência de domínio próprio
    Dado que os fatos documentados do recorte são {"inventarioEmails":"EMAIL_ABRANGIDO_E_CANAL_IDENTIFICADOS","evidenciaDominioEmail":"DOMINIO_PROPRIO_COMPROVADO_NA_REVISAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-006-caput--cenario--dominio-comprovadamente-nao-proprio--3ba2a579b48d
  Cenário: Domínio comprovadamente não próprio
    Dado que os fatos documentados do recorte são {"inventarioEmails":"EMAIL_ABRANGIDO_E_CANAL_IDENTIFICADOS","evidenciaDominioEmail":"DOMINIO_NAO_PROPRIO_COMPROVADO_NA_REVISAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-006-caput--cenario--titularidade-indeterminada--c27b8841dd24
  Cenário: Titularidade indeterminada
    Dado que os fatos documentados do recorte são {"inventarioEmails":"EMAIL_ABRANGIDO_E_CANAL_IDENTIFICADOS","evidenciaDominioEmail":"DOMINIO_OU_TITULARIDADE_INDETERMINADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-006-caput--cenario--e-mail-fora-de-escopo-requer-revisao--8f69cef02085
  Cenário: E-mail fora de escopo requer revisão
    Dado que os fatos documentados do recorte são {"inventarioEmails":"EMAIL_FORA_ESCOPO_DOCUMENTADO","evidenciaDominioEmail":"DOMINIO_PROPRIO_COMPROVADO_NA_REVISAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-006-caput--cenario--inventario-incompleto--e0862829cb15
  Cenário: Inventário incompleto
    Dado que os fatos documentados do recorte são {"inventarioEmails":"INVENTARIO_OU_ESCOPO_INDETERMINADO","evidenciaDominioEmail":"DOMINIO_NAO_PROPRIO_COMPROVADO_NA_REVISAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
