# language: pt
@requirement_REQ-RC16-R59 @rule_BR-RC16-R59 @rule_BR-RC16-art-14-inc-I-base
Funcionalidade: Identificar prestadora nos canais e documentos

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-i--cenario--canal-ou-documento-inventariado-prestadora-visivel-acess--ff06f456b882
  Cenário: canal_ou_documento_inventariado / prestadora_visivel_acessivel_documentada
    Dado que os fatos documentados do recorte são {"superficie":"canal_ou_documento_inventariado","identificacao":"prestadora_visivel_acessivel_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-i--cenario--canal-ou-documento-inventariado-ausencia-ou-dificuldade--8d474ee8400d
  Cenário: canal_ou_documento_inventariado / ausencia_ou_dificuldade_observada
    Dado que os fatos documentados do recorte são {"superficie":"canal_ou_documento_inventariado","identificacao":"ausencia_ou_dificuldade_observada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-i--cenario--canal-ou-documento-inventariado-identificacao-nao-avalia--c43518f64872
  Cenário: canal_ou_documento_inventariado / identificacao_nao_avaliada
    Dado que os fatos documentados do recorte são {"superficie":"canal_ou_documento_inventariado","identificacao":"identificacao_nao_avaliada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-i--cenario--superficie-identificada-errada-prestadora-visivel-acessi--9c86cec8ed72
  Cenário: superficie_identificada_errada / prestadora_visivel_acessivel_documentada
    Dado que os fatos documentados do recorte são {"superficie":"superficie_identificada_errada","identificacao":"prestadora_visivel_acessivel_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-i--cenario--superficie-identificada-errada-ausencia-ou-dificuldade-o--db854bcbc042
  Cenário: superficie_identificada_errada / ausencia_ou_dificuldade_observada
    Dado que os fatos documentados do recorte são {"superficie":"superficie_identificada_errada","identificacao":"ausencia_ou_dificuldade_observada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-i--cenario--superficie-identificada-errada-identificacao-nao-avaliad--103d1dcae8af
  Cenário: superficie_identificada_errada / identificacao_nao_avaliada
    Dado que os fatos documentados do recorte são {"superficie":"superficie_identificada_errada","identificacao":"identificacao_nao_avaliada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-i--cenario--superficie-nao-inventariada-prestadora-visivel-acessivel--182c97a1c159
  Cenário: superficie_nao_inventariada / prestadora_visivel_acessivel_documentada
    Dado que os fatos documentados do recorte são {"superficie":"superficie_nao_inventariada","identificacao":"prestadora_visivel_acessivel_documentada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-i--cenario--superficie-nao-inventariada-ausencia-ou-dificuldade-obse--c4561ad9fe9f
  Cenário: superficie_nao_inventariada / ausencia_ou_dificuldade_observada
    Dado que os fatos documentados do recorte são {"superficie":"superficie_nao_inventariada","identificacao":"ausencia_ou_dificuldade_observada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-014-inc-i--cenario--superficie-nao-inventariada-identificacao-nao-avaliada--6a4f5921a8d2
  Cenário: superficie_nao_inventariada / identificacao_nao_avaliada
    Dado que os fatos documentados do recorte são {"superficie":"superficie_nao_inventariada","identificacao":"identificacao_nao_avaliada"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
