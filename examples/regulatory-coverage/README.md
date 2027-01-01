# REG-13B — nomenclatura e cobertura de testes de modelo

Consumidor de [LexFlow REG-13A PR #21](https://github.com/DevComputaria/LexFlow/pull/21).
O glossário e os índices de origem são arquivados por bytes e digest;
a implementação JS é conferida contra todos os nomes produzidos em Python.
A projeção é **cumulativa sobre REG-12**, sem modificar os IDs, paths,
digests, revisões ou fontes históricas.

```text
<jurisdicao>-<emissores>-<tipo>-<ano>-<numero>--<escopo>--<artefato>--<finalidade>--<chave>
```

IDs nativos novos incluem o prefixo exigido pelo schema PRD, como `DEC-`,
`DROW-`, `SCN-` e `CASE-`, seguido do nome semântico. O registro de aliases
identifica o ID legado, chave lógica, namespace, finalidade, fragmentos,
paths e digests. O código REG-13 é a entrega, não o número da norma.
O índice inclui regras, requisitos, vocabulário, questões, decisões, linhas,
casos, cenários e ReviewRecord. Nomes novos são usados nos YAML e Feature
files; nomes antigos permanecem acessíveis por alias. Não há renomeação
destrutiva nem retarget de revisão.

## Cobertura

| Métrica | RC16 | RC17 | Total |
|---|---:|---:|---:|
| Requisitos | 97 | 44 | 141 |
| Verificações de contrato da especificação | 97 | 44 | 141 |
| Mutações negativas de categoria | 97 | 44 | 141 |
| Requisitos com caso direto anterior | 6 | 3 | 9 |
| Novos requisitos com caso direto | 20 | 17 | 37 |
| Requisitos com caso direto agora | 26 | 20 | 46 |
| Sem caso direto | 71 | 24 | 95 |
| Casos históricos | 20 | 10 | 30 |
| Novos casos de decisão | 107 | 85 | 192 |
| Total de casos de decisão | 127 | 95 | 222 |
| Entidades com nomes/aliases | 1022 | 533 | 1555 |

Os modelos novos têm entradas factuais ligadas a critérios de aceite e
resultados limitados a recorte documentado, revisão de divergência e revisão
de evidência. Os 37 modelos verificam domínio finito, tabelas UNIQUE sem
lacunas/sobreposição, todos os seus ramos com casos e os resultados de
casos explicitamente declarados. Exemplos: conselho/diretoria, prazo de
30 dias, retenções distintas, composição de conglomerado e início de
vigência/comunicação. Não afirmar que os critérios de aceite não modelados,
Gherkin steps ou serviço regulado foram executados.

Verificações estruturais testam categoria, referências normativas,
vínculos de regra, questões e presença de aceites (e rejeitam uma mutação
de categoria por requisito). Não equivalem à cobertura funcional de produção.
Os 95 restantes seguem identificados no relatório como sem cenário direto;
não há evidência operacional e o gate estrito continua bloqueado.

## Uso

```sh
npm run coverage:regulatory
node examples/regulatory-coverage/project.mjs --check ../LexFlow
node examples/regulatory-coverage/project.mjs --materialize 16 /tmp/rc16-reg13
node examples/regulatory-coverage/project.mjs --materialize 17 /tmp/rc17-reg13
node dist/interfaces/cli/main.js -C /tmp/rc17-reg13 test --require-tests --require-bound-scenarios
# Espera falha por revisão pendente:
node dist/interfaces/cli/main.js -C /tmp/rc17-reg13 validate --strict
```

`rcNN-cases.json` é a curadoria explícita por requisito; o delta de decisões e
cenários, name-index, coverage-report e coverage-lock são reproduzíveis.
`--generate ../LexFlow` exige o commit fixado e confere ou cria os artefatos
ausentes, nunca sobrescreve um índice publicado. A verificação offline confere
os snapshots, executa a materialização e compara cada arquivo gerado. RC17
inclui os 2 ReviewRecord anteriores, com alvos intactos.
