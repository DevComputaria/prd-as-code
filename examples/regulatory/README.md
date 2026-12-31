# Módulos regulatórios: BACEN Navigator → LexFlow → PRD as a Code

Módulos independentes por resolução, versionados e em **rascunho para revisão
humana**. As fontes normativas vêm do [BACEN Navigator](https://github.com/DevComputaria/bacen-navigator);
as regras e ambiguidades de origem vêm do [LexFlow](https://github.com/DevComputaria/LexFlow).

| Produto | Regras | Artigos | Unidades da estrutura | Requisitos | Casos | Questões |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| [RC 16/2025](rc-16-2025/README.md), BaaS | 81/81 | 25/25 | 173/173 | 86 | 20 | 10 |
| [RC 17/2025](rc-17-2025/README.md), nomenclatura | 36/36 | 14/14 | 47/47 | 34 | 10 | 9 |
| **Total** | **117/117** | **39/39** | **220/220** | **120** | **30** | **19** |

Os totais de artigos são obtidos dos cabeçalhos no snapshot do Navigator e
do JSON estrutural do LexFlow nos commits fixados, não do README do LexFlow.
Uma regra pode representar um dispositivo, parte dele ou um conjunto de
incisos. Os mapas estruturais registram 96 unidades ligadas diretamente a regras,
105 ligadas a regras agrupadas, 3 a termos e 16 contextos introdutórios.
Cobertura de identificadores não equivale a prova de cobertura
jurídica de todo texto ou equivalência semântica país/regulador/sistema.

## Contrato de rastreabilidade

Cada pasta possui `intent.config.yaml`, `regulatory-catalog.json`, `structural-coverage.json` e
artefatos PRD em `product/`. O catálogo versão `regulatory-module/v2` fica
fora de `product/` e não muda a linguagem PRD.

- **BusinessRule**: existe para cada uma das 117 regras LexFlow; preserva
  identidade e modal de origem separadamente no catálogo. Uma classificação
  (`mappingKind`) diferencia escopo/definição, controle normativo e
  governança/transição (inclusive faculdades/competências do regulador).
  Ela não reclassifica automaticamente a modalidade do texto legal.
- **Requirement**: exigência de produto/controle proposta, com aceite
  específico, vínculo `governed-by` e `externalRefs`. Se o dispositivo não
  impõe requisito de software, a ausência é justificada em `noRequirementReason`.
  Uma permissão não vira obrigação de oferecer o serviço.
- **Decision** e **Gherkin**: triagens de recortes com entradas explícitas,
  casos de decisão verificáveis e cenários associados. Os resultados não
  aprovam contratos, nomes ou conformidade global.
- **OpenQuestion**: toda ambiguidade catalogada pelo LexFlow mantém o
  identificador no namespace da resolução, liga-se às regras afetadas
  e bloqueia aprovação estrita. Questões transversais não inventam
  interpretação de critério ou prazo.
- **Evidence**: não criada, porque nenhuma aplicação ou controle real foi
  executado. Evidências reais virão de testes ou revisão de fontes autorizados.

O catálogo fixa o ato por emissor, tipo, número e data, commit e blob Git
do Navigator, commit LexFlow, SHA-256 de cada YAML, artigo, modalidade,
ambiguidades e IDs locais. `draft-modeled` significa **mapeado em rascunho**,
não aprovado; `reviewStatus: pending` explicita a fila de revisão.
`externalRefs` são ponteiros semânticos, não um resolvedor HTTP nativo.
Mudança de versão exige novo cruzamento e revisão; não atualize a fonte
silenciosamente.

## Executar

Na raiz do repositório, Node.js 22+:

```sh
npm ci
npm run check
npm test
npm run build
node examples/regulatory/verify-model.mjs
node dist/interfaces/cli/main.js -C examples/regulatory/rc-16-2025 validate
node dist/interfaces/cli/main.js -C examples/regulatory/rc-16-2025 test --require-tests --require-bound-scenarios
node dist/interfaces/cli/main.js -C examples/regulatory/rc-16-2025 impact BR-RC16-R16
node dist/interfaces/cli/main.js -C examples/regulatory/rc-17-2025 validate
node dist/interfaces/cli/main.js -C examples/regulatory/rc-17-2025 test --require-tests --require-bound-scenarios
node dist/interfaces/cli/main.js -C examples/regulatory/rc-17-2025 graph --format mermaid
```

`verify-model.mjs` retorna a matriz consolidada de cobertura, tipos de
mapeamento, requisitos, decisões, questões, cenários e casos. Falha se
houver regra sem mapeamento, ID duplicado, referência órfã, ambiguidade
sem questão bloqueante, artefato ativado indevidamente ou fonte ausente.

**A validação estrita dos dois módulos deve falhar** enquanto existirem
`NARRATIVE_RULE` e `OPEN_QUESTION`. A validação não estrita e os casos das
decisões devem passar. Não enfraqueça o gate nem invente fórmulas para
produzir uma aprovação verde. A aprovação regulatória requer análise de
aplicabilidade, condições e exceções, validação de interpretações e
evidência independente; os passos Gherkin e a aplicação não são executados
pelo PRD.

## Verificar as referências externas

Com os repositórios clonados e os commits/objetos fixados acessíveis:

```sh
node examples/regulatory/verify-sources.mjs /caminho/bacen-navigator /caminho/LexFlow
```

O script lê os objetos Git nos commits fixados, não usa `main` flutuante,
não escreve nos repositórios e não consulta a rede por conta própria.
Verifica os 117 YAMLs (hash e identidade), a identidade dos dois atos,
todos os 39 artigos de primeiro nível, hashes de 220 unidades estruturais e a
correspondência lexical dos caputs. Os 115 novos enunciados primários são
comparados com as regras LexFlow fixadas; os dois pilotos preservam suas
projeções anteriores explicitamente. Os fragmentos dos pilotos também são conferidos.

Há duas divergências textuais identificadas nos snapshots, **não ocultadas**:

- RC 16, art. 25: o caput do JSON LexFlow inclui, além da vigência e
  assinatura, rodapé com exposição de motivos e metadados de DOU; o
  Navigator termina na assinatura. Não modelar o rodapé como obrigação.
- RC 17, art. 13: o LexFlow transcreve `no` onde o Navigator apresenta
  `nº` na citação da Resolução CMN 4.935. O texto normativo exato requer
  revisão da representação, sem presumir alteração da revogação.

Com a normalização atual, 24/25 e 13/14 caputs coincidem. Uma diferença
nova no conjunto de discrepâncias interrompe a verificação. Essa
verificação é textual, não um parecer jurídico.

## Evolução

O próximo passo de integração é detectar revisões da norma, localizar
os vínculos afetados, gerar propostas por fragmento e executar gates de
aplicabilidade e verificação. Mantenha o modelo, os controles,
implementações, testes de aplicação e evidências independentes. Nunca
inferir que um dispositivo ausente no LexFlow foi revogado/não aplicável,
ou que uma regra modelada foi implementada.
