# language: pt
@requirement_REQ-RC16-R21 @rule_BR-RC16-R21 @rule_BR-RC16-art-4-par-6-inc-III-base
Funcionalidade: Triagem antes da publicação da oferta

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-par-006-inc-iii--cenario--oferta-baas-com-contrato-classificado--addadf420194
  Cenário: Oferta BaaS com contrato classificado
    Dado que os fatos documentados do recorte são {"categoriaContrato":"ABRANGIDA","rotuloOferta":"BAAS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-par-006-inc-iii--cenario--oferta-usa-rotulo-baas-fora-do-escopo--bac960206daa
  Cenário: Oferta usa rótulo BaaS fora do escopo
    Dado que os fatos documentados do recorte são {"categoriaContrato":"FORA_ESCOPO","rotuloOferta":"BAAS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-par-006-inc-iii--cenario--oferta-nao-baas-com-contrato-fora-do-escopo--cd34330299b7
  Cenário: Oferta não BaaS com contrato fora do escopo
    Dado que os fatos documentados do recorte são {"categoriaContrato":"FORA_ESCOPO","rotuloOferta":"OUTRO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-par-006-inc-iii--cenario--sem-revisao-do-enquadramento--1061990c12e6
  Cenário: Sem revisão do enquadramento
    Dado que os fatos documentados do recorte são {"categoriaContrato":"INDEFINIDA","rotuloOferta":"BAAS"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-016--art-004-par-006-inc-iii--cenario--oferta-nao-baas-em-relacao-abrangida-exige-contexto--336ef435f512
  Cenário: Oferta não BaaS em relação abrangida exige contexto
    Dado que os fatos documentados do recorte são {"categoriaContrato":"ABRANGIDA","rotuloOferta":"OUTRO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
