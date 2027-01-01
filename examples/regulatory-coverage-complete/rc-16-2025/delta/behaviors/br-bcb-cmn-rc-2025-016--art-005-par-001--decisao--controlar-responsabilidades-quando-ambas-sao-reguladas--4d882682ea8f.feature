# language: pt
@requirement_REQ-RC16-R23 @rule_BR-RC16-R23 @rule_BR-RC16-art-5-par-1-base
Funcionalidade: Controlar responsabilidades quando ambas são reguladas

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-par-001--cenario--ambas-autorizadas-documentadas-dois-registros-independen--d32606c8e280
  Cenário: ambas_autorizadas_documentadas / dois_registros_independentes
    Dado que os fatos documentados do recorte são {"autorizacao_partes":"ambas_autorizadas_documentadas","avaliacoes":"dois_registros_independentes"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-par-001--cenario--ambas-autorizadas-documentadas-mesmo-registro-reutilizad--303ef7173bd3
  Cenário: ambas_autorizadas_documentadas / mesmo_registro_reutilizado
    Dado que os fatos documentados do recorte são {"autorizacao_partes":"ambas_autorizadas_documentadas","avaliacoes":"mesmo_registro_reutilizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-par-001--cenario--ambas-autorizadas-documentadas-registro-nao-disponivel--0a58bf632f7b
  Cenário: ambas_autorizadas_documentadas / registro_nao_disponivel
    Dado que os fatos documentados do recorte são {"autorizacao_partes":"ambas_autorizadas_documentadas","avaliacoes":"registro_nao_disponivel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-par-001--cenario--autorizacao-atribuida-parte-errada-dois-registros-indepe--4b786907e4f6
  Cenário: autorizacao_atribuida_parte_errada / dois_registros_independentes
    Dado que os fatos documentados do recorte são {"autorizacao_partes":"autorizacao_atribuida_parte_errada","avaliacoes":"dois_registros_independentes"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-par-001--cenario--autorizacao-atribuida-parte-errada-mesmo-registro-reutil--cea6a0ec6992
  Cenário: autorizacao_atribuida_parte_errada / mesmo_registro_reutilizado
    Dado que os fatos documentados do recorte são {"autorizacao_partes":"autorizacao_atribuida_parte_errada","avaliacoes":"mesmo_registro_reutilizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-par-001--cenario--autorizacao-atribuida-parte-errada-registro-nao-disponiv--1956c90e91f8
  Cenário: autorizacao_atribuida_parte_errada / registro_nao_disponivel
    Dado que os fatos documentados do recorte são {"autorizacao_partes":"autorizacao_atribuida_parte_errada","avaliacoes":"registro_nao_disponivel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-par-001--cenario--autorizacao-inconclusiva-dois-registros-independentes--49509c9cf27f
  Cenário: autorizacao_inconclusiva / dois_registros_independentes
    Dado que os fatos documentados do recorte são {"autorizacao_partes":"autorizacao_inconclusiva","avaliacoes":"dois_registros_independentes"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-par-001--cenario--autorizacao-inconclusiva-mesmo-registro-reutilizado--1aa2f3ae0447
  Cenário: autorizacao_inconclusiva / mesmo_registro_reutilizado
    Dado que os fatos documentados do recorte são {"autorizacao_partes":"autorizacao_inconclusiva","avaliacoes":"mesmo_registro_reutilizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-par-001--cenario--autorizacao-inconclusiva-registro-nao-disponivel--53618514494b
  Cenário: autorizacao_inconclusiva / registro_nao_disponivel
    Dado que os fatos documentados do recorte são {"autorizacao_partes":"autorizacao_inconclusiva","avaliacoes":"registro_nao_disponivel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
