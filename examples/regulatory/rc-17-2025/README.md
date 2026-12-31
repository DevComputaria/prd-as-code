# Resolução Conjunta 17/2025 — Nomenclatura e apresentação ao público

## Módulo regulatório completo em rascunho

A versão modela as **36 regras de origem** presentes no LexFlow, identificadas
por artigo, modalidade, commit, arquivo e SHA-256 no catálogo fixado. Todas
as regras ficam em estado de revisão pendente; não são decisões legais
aprovadas nem regras formalmente executáveis.

| Artefato | Quantidade | Cobertura |
| --- | ---: | --- |
| BusinessRule | 36 | Uma representação em PRD por ID LexFlow; R03 preserva o piloto |
| Requirement | 34 | Propostas específicas de suporte à análise, documentação e acompanhamento |
| Term | 3 | Definições do art. 1º, parágrafo único, incisos I–III |
| OpenQuestion | 9 | A-01 a A-09, bloqueantes, ligados a todos os dispositivos apontados |
| Decision | 3 | Triagem de nomenclatura (R03), domínio próprio (R12), apresentação do plano (R25) |
| Casos de decisão/Gherkin | 10 | 4 + 3 + 3 casos vinculados, exercitando estados contrastantes e inconclusivos |

Os dois dispositivos sem Requirement são R01 (escopo e definições, modelados
como vocabulário e regra de escopo) e R34 (competência normativa do Banco
Central, não obrigação funcional da instituição). R35 (revogação expressa) e
R36 (vigência) recebem requisitos de governança do catálogo, não controles de
conformidade do produto final. Os requisitos não criam obrigação de adotar
software ou artefato específico: são propostas de engenharia para apoiar a
obrigação/vedação/permissão de origem. As permissões e exceções não são
transformadas em obrigação nem em autorização automática. Os links
`related-to` entre regras mantêm a análise de contexto e impacto, sem
inferir implicação lógica ou equivalência semântica.

## Cobertura estrutural e rastreabilidade

- O arquivo `regulatory-catalog.json` contém os 36 vínculos LexFlow/PRD e os
  IDs de requisitos, decisões, perguntas ou termos correspondentes. A
  identificação de fragmentos nos `externalRefs` é uma convenção, não uma
  rota nativa do Navigator.
- A estrutura JSON fixada no LexFlow tem **14 artigos e 47 unidades textuais**
  enumeradas em `structural-coverage.json`: 36 correspondem diretamente a
  regras, três a termos do art. 1º e oito a cláusulas introdutórias/contexto
  de fragmentos filhos. Todos os 47 estão registrados no mapa; nenhum fica
  sem encaminhamento estrutural.
- Os cabeçalhos dos artigos 1–14 do Navigator coincidem com a estrutura
  LexFlow fixada. A comparação textual normalizada dos caputs encontrou
  13 correspondências em 14; o art. 13 apresenta a variante "no" versus "nº"
  na referência à Resolução CMN 4.935/2021. A verificação não afirma equivalência
  semântica nem completude normativa de todos os fragmentos.
- As cláusulas de contexto, as condições de aplicabilidade, os parágrafos de
  exceção e as ambiguidades devem ser revisados conjuntamente. Um mapa
  estrutural de 100% dos IDs LexFlow não implica 100% de conformidade legal.

## Triagem e verificação

Os modelos de decisão tratam observações já classificadas (por exemplo,
evidência sobre domínio próprio ou sobre o prazo de 120 dias). A origem,
confiabilidade e interpretação dessas observações precisam ser verificadas
separadamente. Não há algoritmo de aferição de semelhança, propriedade do
domínio ou contagem de prazos jurídicos neste módulo. A ausência de indício,
`CONDICAO_DOCUMENTADA` ou outro resultado da triagem não libera publicação,
aprova o plano nem atesta conformidade. As exceções dos §§ 1º–2º do art. 3º,
as hipóteses do art. 5º e as exceções dos arts. 8º e 9º estão representadas
em seus próprios dispositivos e exigem avaliação de aplicabilidade.

Na raiz do projeto:

```sh
node dist/interfaces/cli/main.js -C examples/regulatory/rc-17-2025 validate
node dist/interfaces/cli/main.js -C examples/regulatory/rc-17-2025 test --require-tests --require-bound-scenarios
node dist/interfaces/cli/main.js -C examples/regulatory/rc-17-2025 validate --strict
```

Resultados esperados: validação estrutural válida e 10 casos de decisão
aprovados, com todos os cenários vinculados. A validação estrita **deve falhar**
com `NARRATIVE_RULE` nas 36 regras e `OPEN_QUESTION` nas nove perguntas
bloqueantes. Não se enfraquece o gate para ocultar lacunas de interpretação ou
formalização. Não foram criadas evidências de execução em aplicação nem
executados os passos Gherkin; as verificações são do modelo PRD. Consulte o
[guia comum](../README.md) para verificar os hashes e os recortes de origem.
