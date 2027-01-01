# language: pt
@requirement_REQ-RC16-R08 @rule_BR-RC16-R08 @rule_BR-RC16-art-4-caput-base
Funcionalidade: Triagem do escopo contratual

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-caput--cenario--escopo-listado-e-vinculos-documentados--58d9dd1ec143
  Cenário: Escopo listado e vínculos documentados
    Dado que os fatos documentados do recorte são {"inventario":"SO_CATEGORIAS_CONFIRMADAS","referencias":"TODAS_IDENTIFICADAS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-caput--cenario--servico-fora-do-rol-junto-aos-admitidos--1ea2fc8c3bcb
  Cenário: Serviço fora do rol junto aos admitidos
    Dado que os fatos documentados do recorte são {"inventario":"CONTEM_FORA_ESCOPO","referencias":"TODAS_IDENTIFICADAS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-caput--cenario--nenhum-servico-definido--82a612765016
  Cenário: Nenhum serviço definido
    Dado que os fatos documentados do recorte são {"inventario":"SEM_SERVICOS","referencias":"AUSENTES"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-caput--cenario--servico-ainda-nao-classificado--d76f43a2c5a5
  Cenário: Serviço ainda não classificado
    Dado que os fatos documentados do recorte são {"inventario":"CATEGORIA_PENDENTE","referencias":"TODAS_IDENTIFICADAS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-caput--cenario--categorias-sem-versao-de-referencia--fba606771de1
  Cenário: Categorias sem versão de referência
    Dado que os fatos documentados do recorte são {"inventario":"SO_CATEGORIAS_CONFIRMADAS","referencias":"AUSENTES"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
