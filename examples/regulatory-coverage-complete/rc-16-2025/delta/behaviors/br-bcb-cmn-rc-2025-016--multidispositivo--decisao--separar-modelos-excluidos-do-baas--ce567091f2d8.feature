# language: pt
@requirement_REQ-RC16-R07 @rule_BR-RC16-R07
Funcionalidade: Separar modelos excluídos do BaaS

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--excluida-identificada-fonte-anexada--8c5139d604b9
  Cenário: excluida_identificada / fonte_anexada
    Dado que os fatos documentados do recorte são {"categoria":"excluida_identificada","fundamento":"fonte_anexada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--excluida-identificada-fonte-contradiz-categoria--0cf95ff5f3ce
  Cenário: excluida_identificada / fonte_contradiz_categoria
    Dado que os fatos documentados do recorte são {"categoria":"excluida_identificada","fundamento":"fonte_contradiz_categoria"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--excluida-identificada-fonte-ausente--315eb0c92547
  Cenário: excluida_identificada / fonte_ausente
    Dado que os fatos documentados do recorte são {"categoria":"excluida_identificada","fundamento":"fonte_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--hibrido-rotulado-elegivel-fonte-anexada--8503be3be883
  Cenário: hibrido_rotulado_elegivel / fonte_anexada
    Dado que os fatos documentados do recorte são {"categoria":"hibrido_rotulado_elegivel","fundamento":"fonte_anexada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--hibrido-rotulado-elegivel-fonte-contradiz-categoria--69ab67864292
  Cenário: hibrido_rotulado_elegivel / fonte_contradiz_categoria
    Dado que os fatos documentados do recorte são {"categoria":"hibrido_rotulado_elegivel","fundamento":"fonte_contradiz_categoria"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--hibrido-rotulado-elegivel-fonte-ausente--5d034efdb727
  Cenário: hibrido_rotulado_elegivel / fonte_ausente
    Dado que os fatos documentados do recorte são {"categoria":"hibrido_rotulado_elegivel","fundamento":"fonte_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--classificacao-incerta-fonte-anexada--98e6f762501b
  Cenário: classificacao_incerta / fonte_anexada
    Dado que os fatos documentados do recorte são {"categoria":"classificacao_incerta","fundamento":"fonte_anexada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--classificacao-incerta-fonte-contradiz-categoria--510268f69f0b
  Cenário: classificacao_incerta / fonte_contradiz_categoria
    Dado que os fatos documentados do recorte são {"categoria":"classificacao_incerta","fundamento":"fonte_contradiz_categoria"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--multidispositivo--cenario--classificacao-incerta-fonte-ausente--ca390e12a0b7
  Cenário: classificacao_incerta / fonte_ausente
    Dado que os fatos documentados do recorte são {"categoria":"classificacao_incerta","fundamento":"fonte_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
