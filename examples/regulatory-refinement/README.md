# REG-12 — overlay de revisão semântica RC16/RC17

Projeção cumulativa de REG-12 sobre REG-11. Fonte: [LexFlow PR #19](https://github.com/DevComputaria/LexFlow/pull/19). Os bytes do lock, deltas e auditorias de origem são fixados por SHA-256 e verificados; a origem inteira pode ser conferida via objetos Git. Não modifica REG-06 (v2), REG-10 (ReviewRecord) nem REG-11.

| | RC16 | RC17 | Total |
|---|---:|---:|---:|
| Fórmulas parciais auditadas | 126 | 33 | 159 |
| BusinessRule revisadas | 5 | 2 | 7 |
| Term novos | 1 | 0 | 1 |
| FactType novos | 6 | 1 | 7 |
| Alterações YAML | 12 | 3 | 15 |

RC16: condições explícitas de órgão competente, delimitação de contratos e composição de conteúdo contratual; RC17: ausência comprovada de autorização, sem inferir ausência a partir de falta de informação. 152 fórmulas mantidas com justificativa. Nenhuma promoção.

## Verificar e usar

```sh
npm run refinement:check
node examples/regulatory-refinement/project.mjs --check ../LexFlow
node examples/regulatory-refinement/project.mjs --materialize 16 /tmp/rc16-reg12
node examples/regulatory-refinement/project.mjs --materialize 17 /tmp/rc17-reg12 --with-reviews
node dist/interfaces/cli/main.js -C /tmp/rc17-reg12 validate
node dist/interfaces/cli/main.js -C /tmp/rc17-reg12 test --require-tests --require-bound-scenarios
# Strict deve falhar:
node dist/interfaces/cli/main.js -C /tmp/rc17-reg12 validate --strict
```

`source/` contém bytes arquivados do lock, auditorias por dispositivo e deltas. `rc-NN-2025/delta` contém YAML nativo, e `overlay-lock.json` vincula hashes de origem, lock REG-11 e digests canônicos anterior/novo. A materialização valida REG-11 antes de aplicar o novo delta; compara todos os digests não alterados, inclusive os dois ReviewRecord do art. 6 RC17, e executa os casos do motor de decisão. A geração requer commit LexFlow fixado e não altera arquivos existentes; o check offline confere bytes, projeção, inventário e locks, e a opção checkout verifica também os catálogos completos e norma. Não há inferência jurídica nem comprovação operacional.

197/200 fórmulas tipadas (38 estruturadas draft, 159 parciais), 3 limites explícitos sem formulação; 29 questões abertas, 30 casos históricos executados. Gate estrito bloqueado, nenhuma evidência operacional.
