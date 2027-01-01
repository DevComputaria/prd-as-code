# language: pt
@requirement_REQ-RC17-art-10-inc-II-base-CONSTRAINT @rule_BR-RC17-art-10-inc-II-base
Funcionalidade: Evidência da comunicação após efetivação

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-010-inc-ii--cenario--comunicacao-propria-no-intervalo-ate-90--c89e627e3951
  Cenário: Comunicação própria no intervalo até 90
    Dado que os fatos documentados do recorte são {"eventosEfetivacao":"EFETIVACAO_COMUNICACAO_PROPRIA_E_INCIDENCIA_REFERENCIADAS","intervaloPosterior":"DIAS_ATE_90_DESDE_EFETIVACAO_DOCUMENTADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-010-inc-ii--cenario--intervalo-desde-efetivacao-acima-de-90--44983983005e
  Cenário: Intervalo desde efetivação acima de 90
    Dado que os fatos documentados do recorte são {"eventosEfetivacao":"EFETIVACAO_COMUNICACAO_PROPRIA_E_INCIDENCIA_REFERENCIADAS","intervaloPosterior":"DIAS_ACIMA_90_DESDE_EFETIVACAO_DOCUMENTADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-010-inc-ii--cenario--marco-ou-contagem-indeterminados--95a1538c2520
  Cenário: Marco ou contagem indeterminados
    Dado que os fatos documentados do recorte são {"eventosEfetivacao":"EFETIVACAO_COMUNICACAO_PROPRIA_E_INCIDENCIA_REFERENCIADAS","intervaloPosterior":"MARCO_OU_CONTAGEM_INDETERMINADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-010-inc-ii--cenario--so-comunicacao-inicial-documentada--2d68d602d69a
  Cenário: Só comunicação inicial documentada
    Dado que os fatos documentados do recorte são {"eventosEfetivacao":"SO_COMUNICACAO_INICIAL_DOCUMENTADA","intervaloPosterior":"DIAS_ATE_90_DESDE_EFETIVACAO_DOCUMENTADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-010-inc-ii--cenario--efetivacao-ou-incidencia-indefinida--6a3810060bb7
  Cenário: Efetivação ou incidência indefinida
    Dado que os fatos documentados do recorte são {"eventosEfetivacao":"EFETIVACAO_OU_INCIDENCIA_INDETERMINADA","intervaloPosterior":"DIAS_ACIMA_90_DESDE_EFETIVACAO_DOCUMENTADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
