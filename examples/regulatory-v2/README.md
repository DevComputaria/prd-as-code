# RC 16/2025 e RC 17/2025 — projeção regulatória v2

Esta é a migração **aditiva** REG-06. Os módulos históricos em
`examples/regulatory/` (inclusive hashes, decisões, casos e Gherkin) não
mudam. Cada resolução possui produto separado, YAML por artefato e
`projection-lock.json` para o mapa verificável de cláusulas, capítulos,
relações, vocabulário, candidatos, questões e requisitos.

| Cobertura | RC 16 | RC 17 | Total |
|---|---:|---:|---:|
| Fragmentos de origem | 173 | 47 | 220 |
| BusinessRule tipadas v2 | 165 | 35 | 200 |
| Term v2 | 31 | 26 | 57 |
| FactType v2 | 191 | 58 | 249 |
| OpenQuestion bloqueantes | 16 | 13 | 29 |
| Requirement históricas classificadas | 86 | 34 | 120 |
| Requirement adicionais derivadas | 11 | 10 | 21 |
| Cenários históricos preservados | 20 | 10 | 30 |

Requisitos originais: RC16 46 functional, 5 quality, 35 constraint;
RC17 34 functional (comportamentos de análise, inventário e
acompanhamento, não qualidades do software). As 21 adicionais separam
qualidade ou restrição do **serviço ou processo regulado**, sem inventar
SLO de produto: RC16 6 quality e 5 constraint; RC17 2 quality e 8
constraint. Total: 80 functional, 13 quality, 48 constraint.
Todos são draft, com justificativa de categoria, domínios e alvo
(`catalog-or-control` ou `regulated-service-or-process`). As classificações
são juízo de engenharia preliminar, não interpretação jurídica validada.

## Uso e rastreabilidade

```sh
npm run build
node dist/interfaces/cli/main.js -C examples/regulatory-v2/rc-16-2025 validate
node dist/interfaces/cli/main.js -C examples/regulatory-v2/rc-17-2025 validate
node dist/interfaces/cli/main.js -C examples/regulatory-v2/rc-16-2025 test --require-tests --require-bound-scenarios
node dist/interfaces/cli/main.js -C examples/regulatory-v2/rc-17-2025 test --require-tests --require-bound-scenarios
# Espera-se falha até revisão humana:
node dist/interfaces/cli/main.js -C examples/regulatory-v2/rc-16-2025 validate --strict
```

Reconstrução e conferência exata a partir dos repositórios clonados com os
commits fixados (não usar HEAD móvel):

```sh
node examples/regulatory-v2/verify-sources.mjs ../LexFlow ../bacen-navigator
node examples/regulatory-v2/project.mjs ../LexFlow ../bacen-navigator /tmp/new-projection
```

O adaptador lê os blobs nos commits fixados por Git, verifica hash do
catálogo normativo referenciado no semântico, manifest e snapshot
Navigator (SHA-256 e Git blob SHA-1), identidade do ato e igualdade
fragmento a fragmento (texto, hash, locator, parent, hash do bloco).
Requer a correspondência de IDs dos candidatos e questões e preserva
condições/exceções, temporalidade e modalidade. O verificador compara a
árvore regenerada byte a byte, inclusive os artefatos históricos.
Os testes locais/CI verificam lock, cobertura, categorias, integridade
dos YAML e referências; REG-07 ampliará os gates e testes de mutação.

As BusinessRule legadas permanecem no novo produto para preservar IDs,
cenários e decisões anteriores. Cada candidata v2 aponta para as regras
legadas correspondentes. Requisitos históricos com correspondência exata
recebem a ligação governada por candidata; os que correspondem a
definições, contexto, condições ou efeitos sem candidata autônoma ficam
marcados `context-only-legacy`, com fragmentos e relações de origem,
sem converter contexto em nova obrigação. OpenQuestion mantêm IDs
legados compatíveis, substituindo a descrição pelo catálogo de revisão
REG-04; o lock preserva as ocorrências originais, alternativas, impactos,
papéis de revisão e blocos referenciados.

Os casos e Gherkin existentes verificam apenas decisões modeladas, não
executam código de serviço nem comprovam conformidade. O SBVR v2 é um
subconjunto tipado, 172 fórmulas e 28 candidatas que exigem revisão antes
de formulação. Nenhuma regra, decisão ou requisito foi ativado; 29
questões continuam bloqueantes. A revisão técnica não encerra ambiguidades.
