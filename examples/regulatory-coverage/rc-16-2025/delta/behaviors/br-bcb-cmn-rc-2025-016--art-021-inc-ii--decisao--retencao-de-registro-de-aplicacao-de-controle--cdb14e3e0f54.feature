# language: pt
@requirement_REQ-RC16-art-21-inc-II-base-CONSTRAINT @rule_BR-RC16-art-21-inc-II-base
Funcionalidade: Retenção de registro de aplicação de controle

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-021-inc-ii--cenario--evento-correto-com-retencao-minima-documentada--10de1ca87e8a
  Cenário: Evento correto com retenção mínima documentada
    Dado que os fatos documentados do recorte são {"evento":"APLICACAO_MECANISMO","intervalo":"ATENDE_MINIMO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-021-inc-ii--cenario--intervalo-inferior-ao-minimo-expresso--6a3fb20c2151
  Cenário: Intervalo inferior ao mínimo expresso
    Dado que os fatos documentados do recorte são {"evento":"APLICACAO_MECANISMO","intervalo":"INFERIOR_MINIMO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-021-inc-ii--cenario--contagem-vinculada-a-evento-incorreto--9ab020693db0
  Cenário: Contagem vinculada a evento incorreto
    Dado que os fatos documentados do recorte são {"evento":"OUTRO","intervalo":"ATENDE_MINIMO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-021-inc-ii--cenario--evento-inicial-desconhecido--c3643b7c6642
  Cenário: Evento inicial desconhecido
    Dado que os fatos documentados do recorte são {"evento":"INCERTO","intervalo":"ATENDE_MINIMO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-021-inc-ii--cenario--evento-correto-sem-comprovacao-de-intervalo--24435d951878
  Cenário: Evento correto sem comprovação de intervalo
    Dado que os fatos documentados do recorte são {"evento":"APLICACAO_MECANISMO","intervalo":"NAO_DEMONSTRADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
