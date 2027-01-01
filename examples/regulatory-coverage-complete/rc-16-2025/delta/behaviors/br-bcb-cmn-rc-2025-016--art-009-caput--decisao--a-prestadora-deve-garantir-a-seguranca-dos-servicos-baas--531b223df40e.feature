# language: pt
@requirement_REQ-RC16-art-9-caput-security-QUALITY @rule_BR-RC16-art-9-caput-security
Funcionalidade: A prestadora deve garantir a segurança dos serviços BaaS abrangidos.

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-seguranca-registrado-evidencia-controle-seguran--880a4e910b53
  Cenário: criterio_seguranca_registrado / evidencia_controle_seguranca_revisada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_seguranca_registrado","evidencia":"evidencia_controle_seguranca_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-seguranca-registrado-lacuna-seguranca-confirmad--6ef7d07b17ba
  Cenário: criterio_seguranca_registrado / lacuna_seguranca_confirmada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_seguranca_registrado","evidencia":"lacuna_seguranca_confirmada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-seguranca-registrado-controle-nao-avaliado--76577d6ab16f
  Cenário: criterio_seguranca_registrado / controle_nao_avaliado
    Dado que os fatos documentados do recorte são {"criterio":"criterio_seguranca_registrado","evidencia":"controle_nao_avaliado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-de-outra-dimensao-evidencia-controle-seguranca--648037a735c8
  Cenário: criterio_de_outra_dimensao / evidencia_controle_seguranca_revisada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_de_outra_dimensao","evidencia":"evidencia_controle_seguranca_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-de-outra-dimensao-lacuna-seguranca-confirmada--a546df4b2296
  Cenário: criterio_de_outra_dimensao / lacuna_seguranca_confirmada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_de_outra_dimensao","evidencia":"lacuna_seguranca_confirmada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-de-outra-dimensao-controle-nao-avaliado--e9bb32f170bd
  Cenário: criterio_de_outra_dimensao / controle_nao_avaliado
    Dado que os fatos documentados do recorte são {"criterio":"criterio_de_outra_dimensao","evidencia":"controle_nao_avaliado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-nao-revisado-evidencia-controle-seguranca-revis--7ad17cf3c5d9
  Cenário: criterio_nao_revisado / evidencia_controle_seguranca_revisada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_nao_revisado","evidencia":"evidencia_controle_seguranca_revisada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-nao-revisado-lacuna-seguranca-confirmada--052f3b97c76c
  Cenário: criterio_nao_revisado / lacuna_seguranca_confirmada
    Dado que os fatos documentados do recorte são {"criterio":"criterio_nao_revisado","evidencia":"lacuna_seguranca_confirmada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-009-caput--cenario--criterio-nao-revisado-controle-nao-avaliado--a994cada0d6f
  Cenário: criterio_nao_revisado / controle_nao_avaliado
    Dado que os fatos documentados do recorte são {"criterio":"criterio_nao_revisado","evidencia":"controle_nao_avaliado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
