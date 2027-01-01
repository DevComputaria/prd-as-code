# language: pt
@requirement_REQ-RC16-R40-XIV @rule_BR-RC16-R40 @rule_BR-RC16-art-8-inc-XIV-base @rule_BR-RC16-art-8-inc-XIV-payment @rule_BR-RC16-art-8-inc-XIV-receipt @rule_BR-RC16-art-8-inc-XIV-deposit
Funcionalidade: Cláusula XIV — Vedação de movimentação em conta própria

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xiv--cenario--vedacao-pagamento-recebimento-deposito-conta-propria-tre--38c43d82643e
  Cenário: vedacao_pagamento_recebimento_deposito_conta_propria / trecho_localizado
    Dado que os fatos documentados do recorte são {"movimentacao":"vedacao_pagamento_recebimento_deposito_conta_propria","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xiv--cenario--vedacao-pagamento-recebimento-deposito-conta-propria-tre--260d49d575cb
  Cenário: vedacao_pagamento_recebimento_deposito_conta_propria / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"movimentacao":"vedacao_pagamento_recebimento_deposito_conta_propria","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xiv--cenario--vedacao-pagamento-recebimento-deposito-conta-propria-tre--6694b426372f
  Cenário: vedacao_pagamento_recebimento_deposito_conta_propria / trecho_ausente
    Dado que os fatos documentados do recorte são {"movimentacao":"vedacao_pagamento_recebimento_deposito_conta_propria","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xiv--cenario--uma-movimentacao-propria-autorizada-trecho-localizado--ee3a49ef9d0a
  Cenário: uma_movimentacao_propria_autorizada / trecho_localizado
    Dado que os fatos documentados do recorte são {"movimentacao":"uma_movimentacao_propria_autorizada","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xiv--cenario--uma-movimentacao-propria-autorizada-trecho-de-outro-inci--bfc3a438fbe5
  Cenário: uma_movimentacao_propria_autorizada / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"movimentacao":"uma_movimentacao_propria_autorizada","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xiv--cenario--uma-movimentacao-propria-autorizada-trecho-ausente--4567c7171a81
  Cenário: uma_movimentacao_propria_autorizada / trecho_ausente
    Dado que os fatos documentados do recorte são {"movimentacao":"uma_movimentacao_propria_autorizada","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xiv--cenario--escopo-movimentacao-incerto-trecho-localizado--ee7fbe528e37
  Cenário: escopo_movimentacao_incerto / trecho_localizado
    Dado que os fatos documentados do recorte são {"movimentacao":"escopo_movimentacao_incerto","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xiv--cenario--escopo-movimentacao-incerto-trecho-de-outro-inciso--110b10fbd159
  Cenário: escopo_movimentacao_incerto / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"movimentacao":"escopo_movimentacao_incerto","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-xiv--cenario--escopo-movimentacao-incerto-trecho-ausente--4255647342f7
  Cenário: escopo_movimentacao_incerto / trecho_ausente
    Dado que os fatos documentados do recorte são {"movimentacao":"escopo_movimentacao_incerto","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
