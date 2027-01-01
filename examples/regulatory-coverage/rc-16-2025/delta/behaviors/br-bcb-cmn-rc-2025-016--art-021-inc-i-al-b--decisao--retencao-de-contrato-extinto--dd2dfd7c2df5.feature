# language: pt
@requirement_REQ-RC16-art-21-inc-I-al-b-base-CONSTRAINT @rule_BR-RC16-art-21-inc-I-al-b-base
Funcionalidade: Retenção de contrato extinto

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-021-inc-i-al-b--cenario--evento-correto-com-retencao-minima-documentada--705cdab54719
  Cenário: Evento correto com retenção mínima documentada
    Dado que os fatos documentados do recorte são {"evento":"EXTINCAO_CONTRATO","intervalo":"ATENDE_MINIMO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-021-inc-i-al-b--cenario--intervalo-inferior-ao-minimo-expresso--6f06633c7161
  Cenário: Intervalo inferior ao mínimo expresso
    Dado que os fatos documentados do recorte são {"evento":"EXTINCAO_CONTRATO","intervalo":"INFERIOR_MINIMO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-021-inc-i-al-b--cenario--contagem-vinculada-a-evento-incorreto--98c63956df86
  Cenário: Contagem vinculada a evento incorreto
    Dado que os fatos documentados do recorte são {"evento":"OUTRO","intervalo":"ATENDE_MINIMO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-021-inc-i-al-b--cenario--evento-inicial-desconhecido--7097586e1f23
  Cenário: Evento inicial desconhecido
    Dado que os fatos documentados do recorte são {"evento":"INCERTO","intervalo":"ATENDE_MINIMO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-021-inc-i-al-b--cenario--evento-correto-sem-comprovacao-de-intervalo--c0375e08819e
  Cenário: Evento correto sem comprovação de intervalo
    Dado que os fatos documentados do recorte são {"evento":"EXTINCAO_CONTRATO","intervalo":"NAO_DEMONSTRADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
