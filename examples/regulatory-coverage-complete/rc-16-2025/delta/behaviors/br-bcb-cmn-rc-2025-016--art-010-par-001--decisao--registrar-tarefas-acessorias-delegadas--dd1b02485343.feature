# language: pt
@requirement_REQ-RC16-R52 @rule_BR-RC16-R52 @rule_BR-RC16-art-10-par-1-base
Funcionalidade: Registrar tarefas acessórias delegadas

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-001--cenario--escopo-e-procedimento-identificados-prestadora-permanece--4d1dee8f45dc
  Cenário: escopo_e_procedimento_identificados / prestadora_permanece_responsavel
    Dado que os fatos documentados do recorte são {"tarefa":"escopo_e_procedimento_identificados","responsavel":"prestadora_permanece_responsavel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-001--cenario--escopo-e-procedimento-identificados-responsabilidade-tra--897c57369c9f
  Cenário: escopo_e_procedimento_identificados / responsabilidade_transferida
    Dado que os fatos documentados do recorte são {"tarefa":"escopo_e_procedimento_identificados","responsavel":"responsabilidade_transferida"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-001--cenario--escopo-e-procedimento-identificados-responsavel-nao-iden--fb5125d4370e
  Cenário: escopo_e_procedimento_identificados / responsavel_nao_identificado
    Dado que os fatos documentados do recorte são {"tarefa":"escopo_e_procedimento_identificados","responsavel":"responsavel_nao_identificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-001--cenario--escopo-delegado-incompativel-confirmado-prestadora-perma--c962547f3ce3
  Cenário: escopo_delegado_incompativel_confirmado / prestadora_permanece_responsavel
    Dado que os fatos documentados do recorte são {"tarefa":"escopo_delegado_incompativel_confirmado","responsavel":"prestadora_permanece_responsavel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-001--cenario--escopo-delegado-incompativel-confirmado-responsabilidade--82732c2f1c27
  Cenário: escopo_delegado_incompativel_confirmado / responsabilidade_transferida
    Dado que os fatos documentados do recorte são {"tarefa":"escopo_delegado_incompativel_confirmado","responsavel":"responsabilidade_transferida"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-001--cenario--escopo-delegado-incompativel-confirmado-responsavel-nao--9b112ffce14f
  Cenário: escopo_delegado_incompativel_confirmado / responsavel_nao_identificado
    Dado que os fatos documentados do recorte são {"tarefa":"escopo_delegado_incompativel_confirmado","responsavel":"responsavel_nao_identificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-001--cenario--escopo-incerto-ou-sem-delegacao-prestadora-permanece-res--afbc003bbeb6
  Cenário: escopo_incerto_ou_sem_delegacao / prestadora_permanece_responsavel
    Dado que os fatos documentados do recorte são {"tarefa":"escopo_incerto_ou_sem_delegacao","responsavel":"prestadora_permanece_responsavel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-001--cenario--escopo-incerto-ou-sem-delegacao-responsabilidade-transfe--79465416cfd5
  Cenário: escopo_incerto_ou_sem_delegacao / responsabilidade_transferida
    Dado que os fatos documentados do recorte são {"tarefa":"escopo_incerto_ou_sem_delegacao","responsavel":"responsabilidade_transferida"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-010-par-001--cenario--escopo-incerto-ou-sem-delegacao-responsavel-nao-identifi--781ae01ff8c6
  Cenário: escopo_incerto_ou_sem_delegacao / responsavel_nao_identificado
    Dado que os fatos documentados do recorte são {"tarefa":"escopo_incerto_ou_sem_delegacao","responsavel":"responsavel_nao_identificado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
