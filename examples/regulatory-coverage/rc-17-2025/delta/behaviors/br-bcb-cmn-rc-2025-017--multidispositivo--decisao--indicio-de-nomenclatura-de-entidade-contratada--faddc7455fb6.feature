# language: pt
@requirement_REQ-RC17-R17 @rule_BR-RC17-R17
Funcionalidade: Indício de nomenclatura de entidade contratada

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--termo-avaliado-no-recorte-i-sem-indicio--318802b73841
  Cenário: Termo avaliado no recorte I sem indício
    Dado que os fatos documentados do recorte são {"escopoEntidadeOferta":"VINCULO_OFERTA_E_NAO_SUJEICAO_COMPROVADOS","termoEntidade":"SEM_INDICIO_IDENTIFICADO_NA_VERSAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--indicio-em-entidade-abrangida--c0d20c4eb320
  Cenário: Indício em entidade abrangida
    Dado que os fatos documentados do recorte são {"escopoEntidadeOferta":"VINCULO_OFERTA_E_NAO_SUJEICAO_COMPROVADOS","termoEntidade":"INDICIO_TIPO_SUJEITO_AUTORIZACAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--termo-nao-avaliado--643296ccdd9d
  Cenário: Termo não avaliado
    Dado que os fatos documentados do recorte são {"escopoEntidadeOferta":"VINCULO_OFERTA_E_NAO_SUJEICAO_COMPROVADOS","termoEntidade":"TERMO_NAO_AVALIADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--fora-de-escopo-encaminhado-separadamente--90cf77d12232
  Cenário: Fora de escopo encaminhado separadamente
    Dado que os fatos documentados do recorte são {"escopoEntidadeOferta":"FORA_ESCOPO_DOCUMENTADO","termoEntidade":"SEM_INDICIO_IDENTIFICADO_NA_VERSAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--incidencia-incerta-com-indicio--6bbb2cd34c91
  Cenário: Incidência incerta com indício
    Dado que os fatos documentados do recorte são {"escopoEntidadeOferta":"ESCOPO_INDETERMINADO","termoEntidade":"INDICIO_TIPO_SUJEITO_AUTORIZACAO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
