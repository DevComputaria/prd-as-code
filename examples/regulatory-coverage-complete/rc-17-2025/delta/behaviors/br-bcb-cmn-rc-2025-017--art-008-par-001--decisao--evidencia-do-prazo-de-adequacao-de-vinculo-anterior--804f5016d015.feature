# language: pt
@requirement_REQ-RC17-art-8-par-1-base-CONSTRAINT @rule_BR-RC17-art-8-par-1-base
Funcionalidade: Evidência do prazo de adequação de vínculo anterior

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-008-par-001--cenario--adequacao-concluida-no-intervalo-documentado--f0b091016e52
  Cenário: Adequação concluída no intervalo documentado
    Dado que os fatos documentados do recorte são {"marcoHipoteseVinculo":"VINCULO_ANTERIOR_VIGENCIA_E_HIPOTESE_REVISADOS","evidenciaConclusaoPrazo":"ADEQUACAO_COM_DATA_NO_INTERVALO_ANUAL"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "RECORTE_DOCUMENTADO"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-008-par-001--cenario--vencimento-documentado-sem-adequacao--d4bed5665d75
  Cenário: Vencimento documentado sem adequação
    Dado que os fatos documentados do recorte são {"marcoHipoteseVinculo":"VINCULO_ANTERIOR_VIGENCIA_E_HIPOTESE_REVISADOS","evidenciaConclusaoPrazo":"SEM_ADEQUACAO_COM_TERMO_FINAL_VENCIDO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_DIVERGENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-008-par-001--cenario--conclusao-ou-contagem-nao-confirmada--662495af993d
  Cenário: Conclusão ou contagem não confirmada
    Dado que os fatos documentados do recorte são {"marcoHipoteseVinculo":"VINCULO_ANTERIOR_VIGENCIA_E_HIPOTESE_REVISADOS","evidenciaConclusaoPrazo":"CONCLUSAO_OU_CONTAGEM_NAO_CONFIRMADA"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-008-par-001--cenario--hipotese-fora-de-escopo-exige-revisao--6e165b5f32fd
  Cenário: Hipótese fora de escopo exige revisão
    Dado que os fatos documentados do recorte são {"marcoHipoteseVinculo":"VINCULO_POSTERIOR_OU_HIPOTESE_FORA_ESCOPO","evidenciaConclusaoPrazo":"ADEQUACAO_COM_DATA_NO_INTERVALO_ANUAL"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"

  @scenario_SCN-br-bcb-cmn-rc-2025-017--art-008-par-001--cenario--marco-ou-incidencia-indeterminados--e5c190b4f66e
  Cenário: Marco ou incidência indeterminados
    Dado que os fatos documentados do recorte são {"marcoHipoteseVinculo":"MARCO_OU_HIPOTESE_INDETERMINADOS","evidenciaConclusaoPrazo":"SEM_ADEQUACAO_COM_TERMO_FINAL_VENCIDO_DOCUMENTADO"}
    Quando o modelo de triagem é avaliado
    Então o resultado deve ser "REVISAR_EVIDENCIA"
