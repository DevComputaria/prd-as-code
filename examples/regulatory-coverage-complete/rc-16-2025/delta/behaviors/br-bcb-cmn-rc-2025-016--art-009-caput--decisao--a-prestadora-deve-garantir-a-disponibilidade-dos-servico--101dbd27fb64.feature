# language: pt
@requirement_REQ-RC16-art-9-caput-availability-QUALITY @rule_BR-RC16-art-9-caput-availability
Funcionalidade: A prestadora deve garantir a disponibilidade dos serviços BaaS abrangidos.

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-disponibilidade-registrado-observacao-disponibi--76d56cbb0ce7
  Cenário: criterio_disponibilidade_registrado / observacao_disponibilidade_revisada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_disponibilidade_registrado","evidencia":"observacao_disponibilidade_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-disponibilidade-registrado-indisponibilidade-co--41a7610517ef
  Cenário: criterio_disponibilidade_registrado / indisponibilidade_contra_criterio_registrada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_disponibilidade_registrado","evidencia":"indisponibilidade_contra_criterio_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-disponibilidade-registrado-observacao-nao-dispo--16bb17f06619
  Cenário: criterio_disponibilidade_registrado / observacao_nao_disponivel
    Dado que os fatos documentados do recorte são {"criterio":"criterio_disponibilidade_registrado","evidencia":"observacao_nao_disponivel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-de-outra-dimensao-observacao-disponibilidade-re--c4101e9406e0
  Cenário: criterio_de_outra_dimensao / observacao_disponibilidade_revisada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_de_outra_dimensao","evidencia":"observacao_disponibilidade_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-de-outra-dimensao-indisponibilidade-contra-crit--a9aec54648a1
  Cenário: criterio_de_outra_dimensao / indisponibilidade_contra_criterio_registrada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_de_outra_dimensao","evidencia":"indisponibilidade_contra_criterio_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-de-outra-dimensao-observacao-nao-disponivel--bae81e72e98c
  Cenário: criterio_de_outra_dimensao / observacao_nao_disponivel
    Dado que os fatos documentados do recorte são {"criterio":"criterio_de_outra_dimensao","evidencia":"observacao_nao_disponivel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-nao-revisado-observacao-disponibilidade-revisad--aee08a983be0
  Cenário: criterio_nao_revisado / observacao_disponibilidade_revisada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_nao_revisado","evidencia":"observacao_disponibilidade_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-nao-revisado-indisponibilidade-contra-criterio--c2ce3d85c141
  Cenário: criterio_nao_revisado / indisponibilidade_contra_criterio_registrada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_nao_revisado","evidencia":"indisponibilidade_contra_criterio_registrada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-nao-revisado-observacao-nao-disponivel--04620dabdbba
  Cenário: criterio_nao_revisado / observacao_nao_disponivel
    Dado que os fatos documentados do recorte são {"criterio":"criterio_nao_revisado","evidencia":"observacao_nao_disponivel"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
