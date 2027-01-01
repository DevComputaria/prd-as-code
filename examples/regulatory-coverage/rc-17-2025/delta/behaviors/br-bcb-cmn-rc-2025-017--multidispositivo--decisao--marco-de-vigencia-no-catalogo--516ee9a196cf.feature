# language: pt
@requirement_REQ-RC17-R36 @rule_BR-RC17-R36
Funcionalidade: Marco de vigência no catálogo

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--controle-dependente-usa-marco-registrado--bac44968e372
  Cenário: Controle dependente usa marco registrado
    Dado que os fatos documentados do recorte são {"fonteVigencia":"PUBLICACAO_E_VIGENCIA_COM_FONTE_VERSIONADA","marcoControle":"MARCO_VIGENCIA_CORRESPONDENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--controle-usa-indevidamente-evento-posterior--ce43e77c6b99
  Cenário: Controle usa indevidamente evento posterior
    Dado que os fatos documentados do recorte são {"fonteVigencia":"PUBLICACAO_E_VIGENCIA_COM_FONTE_VERSIONADA","marcoControle":"MARCO_SUBSTITUIDO_POR_EVENTO_POSTERIOR"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--controle-nao-avaliado--0c69220cbf65
  Cenário: Controle não avaliado
    Dado que os fatos documentados do recorte são {"fonteVigencia":"PUBLICACAO_E_VIGENCIA_COM_FONTE_VERSIONADA","marcoControle":"CONTROLE_NAO_AVALIADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--fonte-alterada-sem-revisao--3340319ea1da
  Cenário: Fonte alterada sem revisão
    Dado que os fatos documentados do recorte são {"fonteVigencia":"FONTE_ALTERADA_SEM_REVISAO","marcoControle":"MARCO_VIGENCIA_CORRESPONDENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--multidispositivo--cenario--registro-incompleto--5d2f99e9e82e
  Cenário: Registro incompleto
    Dado que os fatos documentados do recorte são {"fonteVigencia":"REGISTRO_INCOMPLETO","marcoControle":"MARCO_SUBSTITUIDO_POR_EVENTO_POSTERIOR"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
