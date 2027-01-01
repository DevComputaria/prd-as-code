# REG-21 / NATIVE-03 — observação factual nativa

[Issue #37](https://github.com/DevComputaria/prd-as-code/issues/37).
O PRD executa observações factuais T/F/U de uma RuleFormalization
nativa draft validada, usando o avaliador open-world de referência.
O adaptador deriva conceitos, papéis e expressões dos artefatos
Term/FactType do próprio modelo compilado; não mantém um vocabulário
duplicado. Não é motor de conformidade e é somente leitura.

33 casos executados pelos seis RFORM existentes:

| RC | Formalizações | Casos anteriores reexecutados | Casos novos | Observações |
|---|---:|---:|---:|---:|
| 16 | 3 | 15 | 0 | 42 |
| 17 | 3 | 10 | 8 | 26 |

Os oito casos RC17 novos verificam a guarda de efetivação corrigida
no inciso II do art. 10: efetivação explicitamente falsa, ausente ou
verdadeira, testemunha de comunicação, domínio completo/incompleto,
exclusividade comprovadamente ausente. Nenhuma contagem de prazo.
25 casos anteriores reproduzem os resultados experimentais; os oito
novos substituem a comparação de paridade do recorte corrigido, não
o histórico experimental. Os 85 casos anteriores experimentais e
981 casos de decisão não se tornam evidência operacional. 990 digests
(984 anteriores + 6 RFORM) e os dois ReviewRecord permanecem iguais.

## Uso direto

```sh
npm run build
node examples/regulatory-native-observation/project.mjs --materialize 17 /tmp/rc17-native-03
node dist/interfaces/cli/main.js -C /tmp/rc17-native-03 list
node dist/interfaces/cli/main.js -C /tmp/rc17-native-03 observe <RFORM-ID> --describe
node dist/interfaces/cli/main.js -C /tmp/rc17-native-03 observe <RFORM-ID> --snapshot <arquivo.json>
```

O `--describe` devolve ID/digest da formalização e da regra alvo,
IDs Term e FactType e assinatura dos papéis. Os exemplos sob
`rc-16-2025/snapshots/` e `rc-17-2025/snapshots/` são entradas
JSON completas, uma por candidato. O relatório contém todos os inputs,
expectativas e observações. Use exatamente o RFORM ID do campo
`formalization.ref` do snapshot correspondente.

Contrato `sbvr-observation/v1`:

```json
{
  "schemaVersion": "sbvr-observation/v1",
  "formalization": {"ref": "<RFORM-ID>", "digest": "sha256:<digest>"},
  "datasetKind": "synthetic",
  "snapshot": {
    "domains": {"<TERM-ID>": {"members": ["entity"], "complete": true}},
    "facts": [{"fact": "<FACT-ID>", "bindings": {"role": "entity"}, "value": "T"}],
    "events": []
  }
}
```

Todo domínio é explícito. Fato ausente é U, não F; inventário incompleto
não prova ausência. Resultado de guarda F é fora do recorte; guarda
U ou exceção desconhecida produz desconhecido; exceção documentada não
concede permissão. Uma execução bem-sucedida pode observar F ou U e
retorna código 0 porque a **observação foi realizada**, não porque a
regra foi satisfeita. Snapshot obsoleto, inválido ou contraditório
retorna erro de operação. Nenhum artefato de Evidence é criado.

```sh
npm run native:observation:check
node examples/regulatory-native-observation/project.mjs --check ../LexFlow
npm test
```

A geração `--generate ../LexFlow` exige origem fixada. Locks verificam
relatórios e snapshots; o resultado não altera o strict. A saída de observação inclui digest SHA-256 do envelope JSON
canônico de entrada, não é atestação de evidência. NATIVE-04
ainda deve integrar temporalidade e restrições de exclusividade com
fontes verificadas; NATIVE-05 depende de revisão competente e evidência
real. Permanecem 159 BusinessRule parciais, três sem fórmula, 29
questões. Não foi feita promoção para conformidade.
