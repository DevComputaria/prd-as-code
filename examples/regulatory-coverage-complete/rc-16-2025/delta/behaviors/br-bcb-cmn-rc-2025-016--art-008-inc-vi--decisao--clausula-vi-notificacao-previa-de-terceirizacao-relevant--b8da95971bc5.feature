# language: pt
@requirement_REQ-RC16-R40-VI @rule_BR-RC16-R40 @rule_BR-RC16-art-8-inc-VI-base @rule_BR-RC16-art-8-inc-VI-embedded
Funcionalidade: Cláusula VI — Notificação prévia de terceirização relevante

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-vi--cenario--notificacao-previa-e-criterio-relevancia-trecho-localiza--5ef4de42831a
  Cenário: notificacao_previa_e_criterio_relevancia / trecho_localizado
    Dado que os fatos documentados do recorte são {"notificacao":"notificacao_previa_e_criterio_relevancia","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-vi--cenario--notificacao-previa-e-criterio-relevancia-trecho-de-outro--9e119ccf4071
  Cenário: notificacao_previa_e_criterio_relevancia / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"notificacao":"notificacao_previa_e_criterio_relevancia","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-vi--cenario--notificacao-previa-e-criterio-relevancia-trecho-ausente--c399bd9b10aa
  Cenário: notificacao_previa_e_criterio_relevancia / trecho_ausente
    Dado que os fatos documentados do recorte são {"notificacao":"notificacao_previa_e_criterio_relevancia","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-vi--cenario--notificacao-apenas-posterior-trecho-localizado--ffc87d7701b6
  Cenário: notificacao_apenas_posterior / trecho_localizado
    Dado que os fatos documentados do recorte são {"notificacao":"notificacao_apenas_posterior","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-vi--cenario--notificacao-apenas-posterior-trecho-de-outro-inciso--ae233874a240
  Cenário: notificacao_apenas_posterior / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"notificacao":"notificacao_apenas_posterior","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-vi--cenario--notificacao-apenas-posterior-trecho-ausente--300aabf6b71f
  Cenário: notificacao_apenas_posterior / trecho_ausente
    Dado que os fatos documentados do recorte são {"notificacao":"notificacao_apenas_posterior","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-vi--cenario--relevancia-inconclusiva-trecho-localizado--f3dfaf81ce75
  Cenário: relevancia_inconclusiva / trecho_localizado
    Dado que os fatos documentados do recorte são {"notificacao":"relevancia_inconclusiva","localizacao":"trecho_localizado"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-vi--cenario--relevancia-inconclusiva-trecho-de-outro-inciso--73510d51295b
  Cenário: relevancia_inconclusiva / trecho_de_outro_inciso
    Dado que os fatos documentados do recorte são {"notificacao":"relevancia_inconclusiva","localizacao":"trecho_de_outro_inciso"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-008-inc-vi--cenario--relevancia-inconclusiva-trecho-ausente--f66465a31345
  Cenário: relevancia_inconclusiva / trecho_ausente
    Dado que os fatos documentados do recorte são {"notificacao":"relevancia_inconclusiva","localizacao":"trecho_ausente"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
