# REG-17 — expansão curada de recortes experimentais SBVR

[Issue #29](https://github.com/DevComputaria/prd-as-code/issues/29).
Continuação aditiva da REG-16, mantendo o mesmo motor factual em mundo
aberto `sbvr-experimental/v1`, a origem LexFlow REG-12/15 e os locks da
REG-16. Não é uma migração nativa para SBVR, aprovação regulatória,
implementação de serviços ou comprovação de cumprimento.

| RC | Dispositivo | Recorte experimental |
|---|---|---|
| 16 | art. 6, III–V | modalidades de conta isoladas; exceção cumulativa local |
| 16 | art. 6, caput | seis ramos; exceções não vazam entre incisos |
| 16 | art. 10, §3 | sigilo, acesso SCR e fornecimento SCR independentes |
| 16 | art. 20, caput | destinações BCB/site separadas |
| 17 | art. 8, caput | enquadramento humano observado, escopo e exceções |
| 17 | art. 9, §1 | testemunha existencial local de plano |
| 17 | art. 9, §2, I | testemunha de requisitos com fundamentação comum |
| 17 | art. 9, §2, II | elaboração/apresentação do mesmo plano |
| 17 | art. 10, caput | deveres em ramos separados; sem calcular prazos |

São 11 modelos novos e 55 casos sintéticos (seis/30 RC16, cinco/25 RC17).
Com os seis modelos REG16, 17 modelos e 85 casos ao todo, compatíveis com
981 casos de decisão históricos. Nenhum resultado T/F/U decide sozinho
aplicabilidade jurídica, permissão, cumprimento ou efetividade.

## Matriz de seleção do trabalho de perfil

Os rótulos REG-15 são sobrepostos; dos 159 parciais, 94 têm pelo menos
uma ação `profile-engineering`. A matriz derivada lista cada um dos 94
com referência e digest original, limitações, perguntas e disposição:

| RC | Elegíveis | Recorte REG16 | Recorte REG17 | Adiados após seleção | Não selecionados |
|---|---:|---:|---:|---:|---:|
| 16 | 84 | 3 | 6 | 4 | 71 |
| 17 | 10 | 0 | 5 | 5 | 0 |
| Total | 94 | 3 | 11 | 9 | 71 |

Os três pilotos anteriores RC17 não têm esse rótulo; por isso não
contam como avanço dos 94. `rc16-selection.json` e
`rc17-selection.json` documentam melhorias concretas e adiamentos
avaliados. Não selecionado não equivale a revisto nem resolvido.
Mesmo nos casos selecionados, as 159 fórmulas nativas permanecem
parciais; os três caputs sem fórmula são estruturais, as 29 questões
continuam pendentes e o gate estrito permanece bloqueado.

## Verificação

```sh
npm run experimental:expansion:check
node examples/regulatory-expansion/project.mjs --check ../LexFlow
npm test
```

Materialização determinística: `--generate ../LexFlow`. A geração
exige a revisão Git LexFlow fixada, verifica os digests de REG15 e REG16
e todos os predicados do modelo contra os artefatos nativos. Os YAML
usam nomes canônicos e são separados por ato. Relatórios reproduzíveis
e locks registram os modelos, seleção e resultados de casos.

Para avaliar snapshot sintético sem gravar ou aprovar evidência:

```sh
node examples/regulatory-expansion/project.mjs --evaluate rc-16-2025/models/<modelo>.yaml /tmp/snapshot.json
```

O modelo deve constar no lock do lote. A exceção documentada não
concede permissão; falta de dado não demonstra negação; a composição
ambígua do art. 8º da RC17 não é inferida dos seus incisos, e os prazos
e dispensas dos arts. 9º e 10 continuam explicitamente pendentes.
