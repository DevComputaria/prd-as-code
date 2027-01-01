# language: pt
@requirement_REQ-RC17-R33 @rule_BR-RC17-R33
Funcionalidade: Cobertura de pedido anteriormente protocolizado

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-011-caput--cenario--capitulos-e-lacunas-registrados--5907a3186a4b
  Cenário: Capítulos e lacunas registrados
    Dado que os fatos documentados do recorte são {"pedidoAutorizacao":"PROTOCOLO_CONTEUDO_E_SITUACAO_DOCUMENTADOS","referenciasCapitulos":"CAPITULOS_I_A_IV_E_LACUNAS_REGISTRADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-011-caput--cenario--capitulo-omitido-do-registro--5517ef61657a
  Cenário: Capítulo omitido do registro
    Dado que os fatos documentados do recorte são {"pedidoAutorizacao":"PROTOCOLO_CONTEUDO_E_SITUACAO_DOCUMENTADOS","referenciasCapitulos":"CAPITULO_OMITIDO_DA_ANALISE_DOCUMENTADAMENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-011-caput--cenario--revisao-incompleta--73fea6313c85
  Cenário: Revisão incompleta
    Dado que os fatos documentados do recorte são {"pedidoAutorizacao":"PROTOCOLO_CONTEUDO_E_SITUACAO_DOCUMENTADOS","referenciasCapitulos":"ANALISE_DE_CAPITULOS_INCOMPLETA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-011-caput--cenario--protocolo-ausente--cd9f0e13bb79
  Cenário: Protocolo ausente
    Dado que os fatos documentados do recorte são {"pedidoAutorizacao":"PROTOCOLO_AUSENTE","referenciasCapitulos":"CAPITULOS_I_A_IV_E_LACUNAS_REGISTRADOS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-011-caput--cenario--situacao-processual-indefinida--fadef573ca61
  Cenário: Situação processual indefinida
    Dado que os fatos documentados do recorte são {"pedidoAutorizacao":"SITUACAO_PROCESSUAL_INDETERMINADA","referenciasCapitulos":"CAPITULO_OMITIDO_DA_ANALISE_DOCUMENTADAMENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
