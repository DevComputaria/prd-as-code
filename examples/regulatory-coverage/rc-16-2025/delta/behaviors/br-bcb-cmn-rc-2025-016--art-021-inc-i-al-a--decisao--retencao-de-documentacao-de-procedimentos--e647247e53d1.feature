# language: pt
@requirement_REQ-RC16-art-21-inc-I-al-a-base-CONSTRAINT @rule_BR-RC16-art-21-inc-I-al-a-base
Funcionalidade: Retenção de documentação de procedimentos

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-021-inc-i-al-a--cenario--evento-correto-com-retencao-minima-documentada--ba8baa5f67c6
  Cenário: Evento correto com retenção mínima documentada
    Dado que os fatos documentados do recorte são {"evento":"EXTINCAO_CONTRATO","intervalo":"ATENDE_MINIMO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-021-inc-i-al-a--cenario--intervalo-inferior-ao-minimo-expresso--ea813ccd2ca1
  Cenário: Intervalo inferior ao mínimo expresso
    Dado que os fatos documentados do recorte são {"evento":"EXTINCAO_CONTRATO","intervalo":"INFERIOR_MINIMO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-021-inc-i-al-a--cenario--contagem-vinculada-a-evento-incorreto--20f45339fcc2
  Cenário: Contagem vinculada a evento incorreto
    Dado que os fatos documentados do recorte são {"evento":"OUTRO","intervalo":"ATENDE_MINIMO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-021-inc-i-al-a--cenario--evento-inicial-desconhecido--420bf414627d
  Cenário: Evento inicial desconhecido
    Dado que os fatos documentados do recorte são {"evento":"INCERTO","intervalo":"ATENDE_MINIMO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-021-inc-i-al-a--cenario--evento-correto-sem-comprovacao-de-intervalo--ba9deae29f56
  Cenário: Evento correto sem comprovação de intervalo
    Dado que os fatos documentados do recorte são {"evento":"EXTINCAO_CONTRATO","intervalo":"NAO_DEMONSTRADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
