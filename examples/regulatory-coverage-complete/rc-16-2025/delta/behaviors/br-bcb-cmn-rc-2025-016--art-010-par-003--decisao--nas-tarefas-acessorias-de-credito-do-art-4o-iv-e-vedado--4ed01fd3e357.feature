# language: pt
@requirement_REQ-RC16-art-10-par-3-scr-data-CONSTRAINT @rule_BR-RC16-art-10-par-3-scr-data
Funcionalidade: Nas tarefas acessórias de crédito do art. 4º, IV, é vedado fornecer informações obtidas do SCR à tomadora.

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-003--cenario--tarefa-acessoria-credito-documentada-ausencia-fornecimen--4a336d85120c
  Cenário: tarefa_acessoria_credito_documentada / ausencia_fornecimento_evidenciada
    Dado que os fatos documentados do recorte são {"tarefa":"tarefa_acessoria_credito_documentada","dados_scr":"ausencia_fornecimento_evidenciada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-003--cenario--tarefa-acessoria-credito-documentada-fornecimento-dados--ffe88144d989
  Cenário: tarefa_acessoria_credito_documentada / fornecimento_dados_scr_confirmado
    Dado que os fatos documentados do recorte são {"tarefa":"tarefa_acessoria_credito_documentada","dados_scr":"fornecimento_dados_scr_confirmado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-003--cenario--tarefa-acessoria-credito-documentada-fornecimento-nao-ve--7bf29daf4ec4
  Cenário: tarefa_acessoria_credito_documentada / fornecimento_nao_verificado
    Dado que os fatos documentados do recorte são {"tarefa":"tarefa_acessoria_credito_documentada","dados_scr":"fornecimento_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-003--cenario--tarefa-classificada-credito-incorretamente-ausencia-forn--19533ffbe277
  Cenário: tarefa_classificada_credito_incorretamente / ausencia_fornecimento_evidenciada
    Dado que os fatos documentados do recorte são {"tarefa":"tarefa_classificada_credito_incorretamente","dados_scr":"ausencia_fornecimento_evidenciada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-003--cenario--tarefa-classificada-credito-incorretamente-fornecimento--a57059951f37
  Cenário: tarefa_classificada_credito_incorretamente / fornecimento_dados_scr_confirmado
    Dado que os fatos documentados do recorte são {"tarefa":"tarefa_classificada_credito_incorretamente","dados_scr":"fornecimento_dados_scr_confirmado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-003--cenario--tarefa-classificada-credito-incorretamente-fornecimento--1af3df86aa1a
  Cenário: tarefa_classificada_credito_incorretamente / fornecimento_nao_verificado
    Dado que os fatos documentados do recorte são {"tarefa":"tarefa_classificada_credito_incorretamente","dados_scr":"fornecimento_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-003--cenario--escopo-incerto-ausencia-fornecimento-evidenciada--66625fd132ab
  Cenário: escopo_incerto / ausencia_fornecimento_evidenciada
    Dado que os fatos documentados do recorte são {"tarefa":"escopo_incerto","dados_scr":"ausencia_fornecimento_evidenciada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-003--cenario--escopo-incerto-fornecimento-dados-scr-confirmado--295431645d5e
  Cenário: escopo_incerto / fornecimento_dados_scr_confirmado
    Dado que os fatos documentados do recorte são {"tarefa":"escopo_incerto","dados_scr":"fornecimento_dados_scr_confirmado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-003--cenario--escopo-incerto-fornecimento-nao-verificado--f7f780cac93a
  Cenário: escopo_incerto / fornecimento_nao_verificado
    Dado que os fatos documentados do recorte são {"tarefa":"escopo_incerto","dados_scr":"fornecimento_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
