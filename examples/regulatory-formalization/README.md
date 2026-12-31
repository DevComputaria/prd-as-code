# REG-11: revisão aditiva das formalizações RC16/RC17

Este módulo é uma **projeção versionada em rascunho**, não uma nova decisão jurídica ou um motor de execução de conformidade. Fonte: [LexFlow PR #17](https://github.com/DevComputaria/LexFlow/pull/17), merge `8129ac2fece8fe04e83133f8525bfbf56719f734`. O catálogo REG-04, o produto v2 REG-06 e os registros REG-10 continuam imutáveis.

| Indicador | RC16 | RC17 | Total |
|---|---:|---:|---:|
| Candidatos | 165 | 35 | 200 |
| Fórmulas estruturadas draft | 36 | 2 | 38 |
| Fórmulas parciais | 126 | 33 | 159 |
| Sem fórmula | 3 | 0 | 3 |
| Novas fórmulas parciais | 24 | 1 | 25 |
| Termos novos | 2 | 2 | 4 |
| Tipos de fato novos | 19 | 8 | 27 |
| Questões pendentes | 16 | 13 | 29 |
| Casos históricos executados | 20 | 10 | 30 |

Os caputs dos arts. 2, 19 e 24 da RC16 permanecem sem fórmula, com razões auditadas; não inventamos um predicado para fingir completude. RC17 art. 8 permanece condicional à avaliação humana documentada, sem decidir a relação lógica dos incisos I/II (A-11). Nenhum registro mitiga automaticamente ambiguidades.

## Arquivos e rastreabilidade

- `source/`: bytes idênticos dos deltas, auditorias e revision-lock do commit LexFlow, fixados por SHA-256 independente. Os catálogos integrais continuam na origem.
- `rc-NN-2025/delta/`: YAML nativo (28 substituições de BusinessRule e 31 adições de Term/FactType). Somente as 28 regras anteriormente sem fórmula mudam: revisão, limitações, formulação quando disponível e revisão de origem. IDs, texto, modalidade, condições, exceções, temporalidade, perguntas e demais artefatos permanecem.
- `overlay-lock.json`: âncora da projeção histórica, pin LexFlow, hashes da origem, inventário de alterações e digest canônico antigo/novo e SHA-256 de cada YAML.
- O pacote base é validado integralmente antes de aplicar a projeção. O delta é regenerado e comparado byte a byte; compilação e casos nativos verificam a materialização. Nenhum artefato não listado pode mudar.

## Uso

```sh
npm run formalization:check
# Verificação adicional com checkout LexFlow contendo os commits fixados:
node examples/regulatory-formalization/project.mjs --check ../LexFlow
# Materializar em diretórios novos, fora de examples/:
node examples/regulatory-formalization/project.mjs --materialize 16 /tmp/rc16-reg11
node examples/regulatory-formalization/project.mjs --materialize 17 /tmp/rc17-reg11 --with-reviews
node dist/interfaces/cli/main.js -C /tmp/rc17-reg11 validate
node dist/interfaces/cli/main.js -C /tmp/rc17-reg11 test --require-tests --require-bound-scenarios
# Deve falhar (gate de revisão):
node dist/interfaces/cli/main.js -C /tmp/rc17-reg11 validate --strict
```

`--generate ../LexFlow` requer os objetos Git fixados e só gera arquivos ausentes ou confere os existentes, sem atualizar pins/locks silenciosamente. A verificação offline confere os insumos arquivados e a base; a verificação externa confere também os bytes dos dois catálogos completos, a norma, metadados, vocabulário anterior e cada formulação alterada contra o Git. Nenhuma consulta de HEAD ou URL mutável é necessária.

A opção `--with-reviews` adiciona os dois ReviewRecord REG-10 da RC17, preservando seus oito alvos cada. Os 30 casos avaliam apenas o modelo de decisão histórico, não executam as 197 fórmulas SBVR, nem o serviço regulado. Gate estrito bloqueado; evidência operacional não coletada e validação jurídica independente pendente.
