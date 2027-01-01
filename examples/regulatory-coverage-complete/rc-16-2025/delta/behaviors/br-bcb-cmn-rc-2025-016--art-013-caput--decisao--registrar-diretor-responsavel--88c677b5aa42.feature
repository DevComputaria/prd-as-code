# language: pt
@requirement_REQ-RC16-R57 @rule_BR-RC16-R57 @rule_BR-RC16-art-13-caput-base
Funcionalidade: Registrar diretor responsável

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-013-caput--cenario--diretor-documento-vigencia-registrados-instituicao-e-pap--d514fc2af4e3
  Cenário: diretor_documento_vigencia_registrados / instituicao_e_papel_corretos
    Dado que os fatos documentados do recorte são {"designacao":"diretor_documento_vigencia_registrados","instituicao":"instituicao_e_papel_corretos"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-013-caput--cenario--diretor-documento-vigencia-registrados-designacao-de-out--7a075c5859cb
  Cenário: diretor_documento_vigencia_registrados / designacao_de_outra_instituicao
    Dado que os fatos documentados do recorte são {"designacao":"diretor_documento_vigencia_registrados","instituicao":"designacao_de_outra_instituicao"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-013-caput--cenario--diretor-documento-vigencia-registrados-papel-nao-verific--0cf1a0a28baf
  Cenário: diretor_documento_vigencia_registrados / papel_nao_verificado
    Dado que os fatos documentados do recorte são {"designacao":"diretor_documento_vigencia_registrados","instituicao":"papel_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-013-caput--cenario--designacao-expirada-instituicao-e-papel-corretos--dd95400094b7
  Cenário: designacao_expirada / instituicao_e_papel_corretos
    Dado que os fatos documentados do recorte são {"designacao":"designacao_expirada","instituicao":"instituicao_e_papel_corretos"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-013-caput--cenario--designacao-expirada-designacao-de-outra-instituicao--eedb1f9e9cab
  Cenário: designacao_expirada / designacao_de_outra_instituicao
    Dado que os fatos documentados do recorte são {"designacao":"designacao_expirada","instituicao":"designacao_de_outra_instituicao"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-013-caput--cenario--designacao-expirada-papel-nao-verificado--de6febba7a3c
  Cenário: designacao_expirada / papel_nao_verificado
    Dado que os fatos documentados do recorte são {"designacao":"designacao_expirada","instituicao":"papel_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-013-caput--cenario--designacao-nao-disponivel-instituicao-e-papel-corretos--82dd49d72a98
  Cenário: designacao_nao_disponivel / instituicao_e_papel_corretos
    Dado que os fatos documentados do recorte são {"designacao":"designacao_nao_disponivel","instituicao":"instituicao_e_papel_corretos"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-013-caput--cenario--designacao-nao-disponivel-designacao-de-outra-instituica--cd8bf07a217a
  Cenário: designacao_nao_disponivel / designacao_de_outra_instituicao
    Dado que os fatos documentados do recorte são {"designacao":"designacao_nao_disponivel","instituicao":"designacao_de_outra_instituicao"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-013-caput--cenario--designacao-nao-disponivel-papel-nao-verificado--db735799b559
  Cenário: designacao_nao_disponivel / papel_nao_verificado
    Dado que os fatos documentados do recorte são {"designacao":"designacao_nao_disponivel","instituicao":"papel_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
