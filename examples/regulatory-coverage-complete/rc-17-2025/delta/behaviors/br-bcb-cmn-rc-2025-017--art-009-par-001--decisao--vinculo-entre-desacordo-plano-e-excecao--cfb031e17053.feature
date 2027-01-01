# language: pt
@requirement_REQ-RC17-R23 @rule_BR-RC17-R23 @rule_BR-RC17-art-9-par-1-base
Funcionalidade: Vínculo entre desacordo, plano e exceção

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-001--cenario--plano-ou-fundamento-especifico-referenciado--a8fe986e1130
  Cenário: Plano ou fundamento específico referenciado
    Dado que os fatos documentados do recorte são {"desacordoRastreado":"DISPOSITIVO_E_AVALIACAO_DO_DESACORDO_REFERENCIADOS","registroTratamento":"PLANO_VINCULADO_OU_FUNDAMENTO_EXCECAO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-001--cenario--desacordo-sem-tratamento-identificado--868b3e9a20dc
  Cenário: Desacordo sem tratamento identificado
    Dado que os fatos documentados do recorte são {"desacordoRastreado":"DISPOSITIVO_E_AVALIACAO_DO_DESACORDO_REFERENCIADOS","registroTratamento":"DESACORDO_SEM_PLANO_NEM_FUNDAMENTO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-001--cenario--excecao-sem-revisao-concluida--9eb6e8a42a25
  Cenário: Exceção sem revisão concluída
    Dado que os fatos documentados do recorte são {"desacordoRastreado":"DISPOSITIVO_E_AVALIACAO_DO_DESACORDO_REFERENCIADOS","registroTratamento":"EXCECAO_PENDENTE_OU_VINCULO_INDETERMINADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-001--cenario--ausencia-de-desacordo-exige-outra-avaliacao--6283d1af190a
  Cenário: Ausência de desacordo exige outra avaliação
    Dado que os fatos documentados do recorte são {"desacordoRastreado":"SEM_DESACORDO_DOCUMENTADO","registroTratamento":"PLANO_VINCULADO_OU_FUNDAMENTO_EXCECAO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-009-par-001--cenario--dispositivo-afetado-nao-definido--d6a41c613534
  Cenário: Dispositivo afetado não definido
    Dado que os fatos documentados do recorte são {"desacordoRastreado":"DISPOSITIVOS_AFETADOS_INDETERMINADOS","registroTratamento":"DESACORDO_SEM_PLANO_NEM_FUNDAMENTO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
