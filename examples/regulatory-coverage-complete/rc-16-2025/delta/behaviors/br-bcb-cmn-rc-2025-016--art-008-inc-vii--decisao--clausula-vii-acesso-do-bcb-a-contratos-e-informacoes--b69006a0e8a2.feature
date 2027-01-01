# language: pt
@requirement_REQ-RC16-R40-VII @rule_BR-RC16-R40 @rule_BR-RC16-art-8-inc-VII-base
Funcionalidade: Cláusula VII — Acesso do BCB a contratos e informações

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-vii--cenario--contrato-documentos-informacoes-procedimentos-codigos-tr--af9a47bb4e2d
  Cenário: contrato_documentos_informacoes_procedimentos_codigos / trecho_localizado
    Dado que os fatos documentados do recorte são {"acesso_bcb":"contrato_documentos_informacoes_procedimentos_codigos","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-vii--cenario--contrato-documentos-informacoes-procedimentos-codigos-tr--aff1e04c1784
  Cenário: contrato_documentos_informacoes_procedimentos_codigos / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"acesso_bcb":"contrato_documentos_informacoes_procedimentos_codigos","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-vii--cenario--contrato-documentos-informacoes-procedimentos-codigos-tr--a9e81020b50e
  Cenário: contrato_documentos_informacoes_procedimentos_codigos / trecho_ausente
    Dado que os fatos documentados do recorte são {"acesso_bcb":"contrato_documentos_informacoes_procedimentos_codigos","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-vii--cenario--acesso-autoridade-excluido-trecho-localizado--d06fc3e41741
  Cenário: acesso_autoridade_excluido / trecho_localizado
    Dado que os fatos documentados do recorte são {"acesso_bcb":"acesso_autoridade_excluido","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-vii--cenario--acesso-autoridade-excluido-trecho-de-outro-inciso--5425eef9d97c
  Cenário: acesso_autoridade_excluido / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"acesso_bcb":"acesso_autoridade_excluido","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-vii--cenario--acesso-autoridade-excluido-trecho-ausente--dbcbdfc244af
  Cenário: acesso_autoridade_excluido / trecho_ausente
    Dado que os fatos documentados do recorte são {"acesso_bcb":"acesso_autoridade_excluido","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-vii--cenario--escopo-acesso-incerto-trecho-localizado--a5a33626d1bb
  Cenário: escopo_acesso_incerto / trecho_localizado
    Dado que os fatos documentados do recorte são {"acesso_bcb":"escopo_acesso_incerto","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-vii--cenario--escopo-acesso-incerto-trecho-de-outro-inciso--05c672fe75b7
  Cenário: escopo_acesso_incerto / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"acesso_bcb":"escopo_acesso_incerto","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-vii--cenario--escopo-acesso-incerto-trecho-ausente--90101869b9a2
  Cenário: escopo_acesso_incerto / trecho_ausente
    Dado que os fatos documentados do recorte são {"acesso_bcb":"escopo_acesso_incerto","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
