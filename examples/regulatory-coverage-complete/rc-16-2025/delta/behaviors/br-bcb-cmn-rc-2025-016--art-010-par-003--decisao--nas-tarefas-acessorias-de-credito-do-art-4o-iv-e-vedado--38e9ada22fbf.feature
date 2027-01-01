# language: pt
@requirement_REQ-RC16-art-10-par-3-scr-access-CONSTRAINT @rule_BR-RC16-art-10-par-3-scr-access
Funcionalidade: Nas tarefas acessórias de crédito do art. 4º, IV, é vedado disponibilizar acesso ao SCR à tomadora.

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-003--cenario--tarefa-acessoria-credito-documentada-ausencia-disponibil--169d8d01b02e
  Cenário: tarefa_acessoria_credito_documentada / ausencia_disponibilizacao_evidenciada
    Dado que os fatos documentados do recorte são {"tarefa":"tarefa_acessoria_credito_documentada","acesso_scr":"ausencia_disponibilizacao_evidenciada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-003--cenario--tarefa-acessoria-credito-documentada-acesso-scr-disponib--86c4d0222b50
  Cenário: tarefa_acessoria_credito_documentada / acesso_scr_disponibilizado_confirmado
    Dado que os fatos documentados do recorte são {"tarefa":"tarefa_acessoria_credito_documentada","acesso_scr":"acesso_scr_disponibilizado_confirmado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-003--cenario--tarefa-acessoria-credito-documentada-acesso-nao-verifica--7348beab1c29
  Cenário: tarefa_acessoria_credito_documentada / acesso_nao_verificado
    Dado que os fatos documentados do recorte são {"tarefa":"tarefa_acessoria_credito_documentada","acesso_scr":"acesso_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-003--cenario--tarefa-classificada-credito-incorretamente-ausencia-disp--98e5f3dd2b2b
  Cenário: tarefa_classificada_credito_incorretamente / ausencia_disponibilizacao_evidenciada
    Dado que os fatos documentados do recorte são {"tarefa":"tarefa_classificada_credito_incorretamente","acesso_scr":"ausencia_disponibilizacao_evidenciada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-003--cenario--tarefa-classificada-credito-incorretamente-acesso-scr-di--8fcf003b6f47
  Cenário: tarefa_classificada_credito_incorretamente / acesso_scr_disponibilizado_confirmado
    Dado que os fatos documentados do recorte são {"tarefa":"tarefa_classificada_credito_incorretamente","acesso_scr":"acesso_scr_disponibilizado_confirmado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-003--cenario--tarefa-classificada-credito-incorretamente-acesso-nao-ve--1066ee068eaa
  Cenário: tarefa_classificada_credito_incorretamente / acesso_nao_verificado
    Dado que os fatos documentados do recorte são {"tarefa":"tarefa_classificada_credito_incorretamente","acesso_scr":"acesso_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-003--cenario--escopo-incerto-ausencia-disponibilizacao-evidenciada--ae6156ee467c
  Cenário: escopo_incerto / ausencia_disponibilizacao_evidenciada
    Dado que os fatos documentados do recorte são {"tarefa":"escopo_incerto","acesso_scr":"ausencia_disponibilizacao_evidenciada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-003--cenario--escopo-incerto-acesso-scr-disponibilizado-confirmado--97d0c5dccbac
  Cenário: escopo_incerto / acesso_scr_disponibilizado_confirmado
    Dado que os fatos documentados do recorte são {"tarefa":"escopo_incerto","acesso_scr":"acesso_scr_disponibilizado_confirmado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-003--cenario--escopo-incerto-acesso-nao-verificado--5ffa88c4891a
  Cenário: escopo_incerto / acesso_nao_verificado
    Dado que os fatos documentados do recorte são {"tarefa":"escopo_incerto","acesso_scr":"acesso_nao_verificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
