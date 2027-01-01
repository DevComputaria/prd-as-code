# language: pt
@requirement_REQ-RC16-R24 @rule_BR-RC16-R24 @rule_BR-RC16-art-5-par-2-base
Funcionalidade: Evidência de aprovação pelo órgão competente

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-par-002--cenario--conselho-existente-aprovou-politica--c904fece164c
  Cenário: Conselho existente aprovou política
    Dado que os fatos documentados do recorte são {"estrutura":"CONSELHO_EXISTE","documento":"CONSELHO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-par-002--cenario--diretoria-aprovou-com-conselho-existente--fb46c560bb46
  Cenário: Diretoria aprovou com conselho existente
    Dado que os fatos documentados do recorte são {"estrutura":"CONSELHO_EXISTE","documento":"DIRETORIA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-par-002--cenario--inexistencia-de-conselho-demonstrada-e-diretoria-aprovou--50512cd97250
  Cenário: Inexistência de conselho demonstrada e diretoria aprovou
    Dado que os fatos documentados do recorte são {"estrutura":"SEM_CONSELHO","documento":"DIRETORIA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-par-002--cenario--documento-contradiz-ausencia-de-conselho--308a583c0836
  Cenário: Documento contradiz ausência de conselho
    Dado que os fatos documentados do recorte são {"estrutura":"SEM_CONSELHO","documento":"CONSELHO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-par-002--cenario--nao-se-conhece-estrutura-institucional--d7352a1735fd
  Cenário: Não se conhece estrutura institucional
    Dado que os fatos documentados do recorte são {"estrutura":"INCERTA","documento":"DIRETORIA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-par-002--cenario--aprovacao-nao-localizada--7db6035643a9
  Cenário: Aprovação não localizada
    Dado que os fatos documentados do recorte são {"estrutura":"CONSELHO_EXISTE","documento":"AUSENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-005-par-002--cenario--sem-conselho-e-sem-documento-de-diretoria--815d49faf580
  Cenário: Sem conselho e sem documento de diretoria
    Dado que os fatos documentados do recorte são {"estrutura":"SEM_CONSELHO","documento":"AUSENTE"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
