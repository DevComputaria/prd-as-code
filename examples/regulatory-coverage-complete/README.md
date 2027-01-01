# REG-14 — cobertura de recortes de modelo dos 141 requisitos

Incremento cumulativo sobre [REG-13B PR #22](https://github.com/DevComputaria/prd-as-code/pull/22), commit `1d71dc1a7ae5a04661807dfb52bf4b75abcc9883`. [Issue #23](https://github.com/DevComputaria/prd-as-code/issues/23).

## Resultados

| Indicador | RC16 | RC17 | Total |
|---|---:|---:|---:|
| Requisitos | 97 | 44 | 141 |
| Requisitos com cenário direto REG-13 | 26 | 20 | 46 |
| Novos requisitos com cenário direto | 71 | 24 | 95 |
| Requisitos com cenário direto REG-14 | 97 | 44 | 141 |
| Casos anteriores | 127 | 95 | 222 |
| Novos casos | 639 | 120 | 759 |
| Total casos de decisão | 766 | 215 | 981 |
| Mutações de tabela novas | 284 | 96 | 380 |
| Contratos estruturais e mutações de categoria (cada) | 97 | 44 | 141 |
| Entidades com alias/nome cumulativo | 3010 | 917 | 3927 |

Os 95 requisitos foram modelados mediante recortes factuais de triagem
documental, com resultados `RECORTE_DOCUMENTADO`, `REVISAR_DIVERGENCIA`
ou `REVISAR_EVIDENCIA`. Dois ou mais campos factuais distinguem presença,
divergência e incerteza de evidência. Foram executados os domínios finitos
das novas tabelas UNIQUE, casos explícitos com todos os ramos e quatro
mutações de entrada/tabela por novo modelo: falta de campo, valor não
declarado, lacuna e sobreposição. Casos antigos são reexecutados sem alteração.

**100% de requisitos com pelo menos um caso de modelo diretamente vinculado,
não 100% de critérios de aceite comprovados nem cobertura de código ou serviço.**
O relatório registra critérios vinculados a recortes e critérios não vinculados;
para os nove modelos mais antigos não se afirma cobertura por critério. Todos
os registros mantêm `fullAcceptanceVerified: false`. Não há evidência real,
29 questões seguem pendentes, 159 fórmulas parciais e três sem fórmula.
Modelo de decisão não resolve interpretação jurídica ou substitui execução
de Gherkin/serviço.

## Artefatos

- `rcNN-cases.json`: curadoria por requisito, dispositivo, critérios, entradas,
  linhas e resultados esperados explícitos. `rcNN-blocked.json`: inventário
  de recortes sem modelo defensável (vazio nesta entrega, não significa
  ausência de lacunas jurídicas).
- `rc-NN-2025/delta/`: novos YAML DMN e Gherkin com nomes canônicos REG-13.
- `name-index.json`: somente novos nomes, com hash do índice REG-13 e
  total cumulativo; o consumidor une os dois índices sem reescrever aliases.
- `coverage-report.json` e `coverage-lock.json`: inventário, critérios,
  casos, mutações, hashes da base e dos novos artefatos.

## Uso

```sh
npm run coverage:complete
node examples/regulatory-coverage-complete/project.mjs --materialize 16 /tmp/rc16-reg14
node examples/regulatory-coverage-complete/project.mjs --materialize 17 /tmp/rc17-reg14
node dist/interfaces/cli/main.js -C /tmp/rc17-reg14 test --require-tests --require-bound-scenarios
# deve falhar: revisão estrita
node dist/interfaces/cli/main.js -C /tmp/rc17-reg14 validate --strict
```

`--generate` exige a base REG-13 pinada e só cria ausentes, não sobrescreve
arquivos existentes. O check offline materializa e compara todos os bytes,
executa o compilador e casos anteriores e novos, valida todos os 141
contratos, rejeita mutações, confirma aliases anteriores e 2 ReviewRecord
(RC17), e preserva strict bloqueado. Nenhum YAML SBVR histórico foi alterado.
