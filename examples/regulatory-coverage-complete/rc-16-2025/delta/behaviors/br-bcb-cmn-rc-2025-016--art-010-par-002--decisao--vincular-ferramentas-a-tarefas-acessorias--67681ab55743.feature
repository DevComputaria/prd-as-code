# language: pt
@requirement_REQ-RC16-R53 @rule_BR-RC16-R53 @rule_BR-RC16-art-10-par-2-base
Funcionalidade: Vincular ferramentas a tarefas acessórias

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-002--cenario--versao-e-entrega-registradas-versao-e-disponibilizacao-r--f345fe4303b6
  Cenário: versao_e_entrega_registradas / versao_e_disponibilizacao_registradas
    Dado que os fatos documentados do recorte são {"procedimento":"versao_e_entrega_registradas","ferramenta":"versao_e_disponibilizacao_registradas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-002--cenario--versao-e-entrega-registradas-ferramenta-associada-tarefa--de66efa7a86a
  Cenário: versao_e_entrega_registradas / ferramenta_associada_tarefa_errada
    Dado que os fatos documentados do recorte são {"procedimento":"versao_e_entrega_registradas","ferramenta":"ferramenta_associada_tarefa_errada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-002--cenario--versao-e-entrega-registradas-mecanismo-nao-identificado--9a1281eac7c4
  Cenário: versao_e_entrega_registradas / mecanismo_nao_identificado
    Dado que os fatos documentados do recorte são {"procedimento":"versao_e_entrega_registradas","ferramenta":"mecanismo_nao_identificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-002--cenario--procedimento-incompativel-confirmado-versao-e-disponibil--eb0f3deace17
  Cenário: procedimento_incompativel_confirmado / versao_e_disponibilizacao_registradas
    Dado que os fatos documentados do recorte são {"procedimento":"procedimento_incompativel_confirmado","ferramenta":"versao_e_disponibilizacao_registradas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-002--cenario--procedimento-incompativel-confirmado-ferramenta-associad--8e43b7aafe49
  Cenário: procedimento_incompativel_confirmado / ferramenta_associada_tarefa_errada
    Dado que os fatos documentados do recorte são {"procedimento":"procedimento_incompativel_confirmado","ferramenta":"ferramenta_associada_tarefa_errada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-002--cenario--procedimento-incompativel-confirmado-mecanismo-nao-ident--faa479f5e421
  Cenário: procedimento_incompativel_confirmado / mecanismo_nao_identificado
    Dado que os fatos documentados do recorte são {"procedimento":"procedimento_incompativel_confirmado","ferramenta":"mecanismo_nao_identificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-002--cenario--procedimento-nao-identificado-versao-e-disponibilizacao--1c071c9fcb29
  Cenário: procedimento_nao_identificado / versao_e_disponibilizacao_registradas
    Dado que os fatos documentados do recorte são {"procedimento":"procedimento_nao_identificado","ferramenta":"versao_e_disponibilizacao_registradas"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-002--cenario--procedimento-nao-identificado-ferramenta-associada-taref--7527c3d62a8c
  Cenário: procedimento_nao_identificado / ferramenta_associada_tarefa_errada
    Dado que os fatos documentados do recorte são {"procedimento":"procedimento_nao_identificado","ferramenta":"ferramenta_associada_tarefa_errada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-002--cenario--procedimento-nao-identificado-mecanismo-nao-identificado--cb68d7dd28a7
  Cenário: procedimento_nao_identificado / mecanismo_nao_identificado
    Dado que os fatos documentados do recorte são {"procedimento":"procedimento_nao_identificado","ferramenta":"mecanismo_nao_identificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
