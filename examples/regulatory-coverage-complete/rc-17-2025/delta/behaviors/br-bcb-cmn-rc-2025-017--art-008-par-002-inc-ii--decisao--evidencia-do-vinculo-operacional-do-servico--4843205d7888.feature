# language: pt
@requirement_REQ-RC17-R21 @rule_BR-RC17-R21
Funcionalidade: Evidência do vínculo operacional do serviço

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-008-par-002-inc-ii--cenario--fundamentacao-documentada--303b6dac1c71
  Cenário: Fundamentação documentada
    Dado que os fatos documentados do recorte são {"objetoContrato":"SERVICO_E_VINCULO_OPERACIONAL_DESCRITOS","fundamentacaoNatureza":"EVIDENCIA_OPERACIONAL_E_JUSTIFICATIVA_REFERENCIADAS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-008-par-002-inc-ii--cenario--evidencia-contradiz-natureza-declarada--46d66eb8e55f
  Cenário: Evidência contradiz natureza declarada
    Dado que os fatos documentados do recorte são {"objetoContrato":"SERVICO_E_VINCULO_OPERACIONAL_DESCRITOS","fundamentacaoNatureza":"EVIDENCIA_CONTRADIZ_NATUREZA_ALEGADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-008-par-002-inc-ii--cenario--natureza-duvidosa--0f86814ed65d
  Cenário: Natureza duvidosa
    Dado que os fatos documentados do recorte são {"objetoContrato":"SERVICO_E_VINCULO_OPERACIONAL_DESCRITOS","fundamentacaoNatureza":"CLASSIFICACAO_DUVIDOSA_OU_SEM_EVIDENCIA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-008-par-002-inc-ii--cenario--objeto-do-contrato-ausente--7c1b10cf7183
  Cenário: Objeto do contrato ausente
    Dado que os fatos documentados do recorte são {"objetoContrato":"OBJETO_NAO_DESCRITO","fundamentacaoNatureza":"EVIDENCIA_OPERACIONAL_E_JUSTIFICATIVA_REFERENCIADAS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-008-par-002-inc-ii--cenario--vinculo-operacional-indefinido--9bab1e6b3be9
  Cenário: Vínculo operacional indefinido
    Dado que os fatos documentados do recorte são {"objetoContrato":"VINCULO_COM_OFERTA_INDETERMINADO","fundamentacaoNatureza":"EVIDENCIA_CONTRADIZ_NATUREZA_ALEGADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
