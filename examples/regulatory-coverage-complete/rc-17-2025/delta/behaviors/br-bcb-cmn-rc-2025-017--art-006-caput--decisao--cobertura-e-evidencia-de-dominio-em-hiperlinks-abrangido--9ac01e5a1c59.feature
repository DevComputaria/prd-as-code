# language: pt
@requirement_REQ-RC17-art-6-caput-link-CONSTRAINT @rule_BR-RC17-art-6-caput-link
Funcionalidade: Cobertura e evidência de domínio em hiperlinks abrangidos

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-006-caput--cenario--link-identificado-e-dominio-proprio-documentado--bf6a7b0298d7
  Cenário: Link identificado e domínio próprio documentado
    Dado que os fatos documentados do recorte são {"inventarioHiperlinks":"HIPERLINK_ABRANGIDO_E_CANAL_IDENTIFICADOS","evidenciaDominioLink":"DOMINIO_PROPRIO_COMPROVADO_NA_REVISAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-006-caput--cenario--dominio-avaliado-como-nao-proprio-com-prova--9092d7d7f476
  Cenário: Domínio avaliado como não próprio com prova
    Dado que os fatos documentados do recorte são {"inventarioHiperlinks":"HIPERLINK_ABRANGIDO_E_CANAL_IDENTIFICADOS","evidenciaDominioLink":"DOMINIO_NAO_PROPRIO_COMPROVADO_NA_REVISAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-006-caput--cenario--redirecionamento-ou-titularidade-incertos--4be1704cc86c
  Cenário: Redirecionamento ou titularidade incertos
    Dado que os fatos documentados do recorte são {"inventarioHiperlinks":"HIPERLINK_ABRANGIDO_E_CANAL_IDENTIFICADOS","evidenciaDominioLink":"DOMINIO_OU_TITULARIDADE_INDETERMINADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-006-caput--cenario--link-fora-de-escopo-requer-revisao--ce37a7987dd5
  Cenário: Link fora de escopo requer revisão
    Dado que os fatos documentados do recorte são {"inventarioHiperlinks":"HIPERLINK_FORA_ESCOPO_DOCUMENTADO","evidenciaDominioLink":"DOMINIO_PROPRIO_COMPROVADO_NA_REVISAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-006-caput--cenario--escopo-ou-cadeia-de-destino-indeterminados--be52d982a531
  Cenário: Escopo ou cadeia de destino indeterminados
    Dado que os fatos documentados do recorte são {"inventarioHiperlinks":"ESCOPO_OU_CADEIA_REDIRECIONAMENTO_INDETERMINADOS","evidenciaDominioLink":"DOMINIO_NAO_PROPRIO_COMPROVADO_NA_REVISAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
