# REG-18 — RC 17/2025: migração nativa do perfil SBVR

## Objetivo e posição atual

Propor uma evolução **aditiva, versionada e verificável** do PRD as a Code.
O ponto de partida é o catálogo LexFlow REG12 fixado pelo REG17
(`semantic/catalogs/reg12/rc17-sbvr.yaml`, commit
`cd6fd163d7c26f2849d5a3e0afc352e3cdce02a6`, SHA-256
`16a3a16bfb7b2304290b1854e07856d191aeefcec03b43d105767956fe06f11d`),
a matriz `examples/regulatory-structural-review/rc-17-2025/residual-matrix.json`
e o relatório `examples/regulatory-expansion/rc-17-2025/report.json`.

A matriz identifica **10 candidatos parciais com trabalho de perfil**; todos
foram considerados pelo lote REG17, cinco receberam modelos experimentais (25
snapshots sintéticos) e cinco foram adiados. Permanecem 33 fórmulas parciais
nativas RC17. Os três pilotos REG16 (15 snapshots) são adicionais e não
pertencem às dez linhas acima. A suíte de decisões históricas tem 215 casos
RC17 independentes dos experimentos. Nenhuma dessas contagens significa
cobertura da aplicação, revisão jurídica, aprovação OMG/SBVR ou resolução de
questões normativas.

**Este plano não muda runtime, esquema, fórmulas, histórico ou status.** O objetivo
de um perfil nativo é especificar estrutura e semântica verificáveis. A aceitação
da engenharia do perfil não implica promover BusinessRules regulatórias.

## 1. Diagnóstico baseado no código existente

| Capacidade | Contrato atual | Gap real e fronteira |
|---|---|---|
| Parsing de artefatos | `src/compiler/compile.ts: createCompiler, yaml`: YAML estrito sem aliases, validação AJV por kind, canonicalização, `inspectSemantics` | Já há base para um novo kind RuleFormalization; não substituir parser ou schema BusinessRule v2. |
| Gramática nativa | `scripts/generate-schemas.py`: `typed_expr`, `typed_formulation`, `specs['BusinessRule']`; `framework/schemas/BusinessRule.schema.json` e `artifact.schema.json` gerados | v2 aceita quantificadores apenas no prefixo plano; AST fact/all/any/not/implies. Não há binder lexical dentro da expressão ou conjunto de ramos com guardas independentes. |
| Validação e grafo | `src/compiler/semantics.ts: inspectSemantics`, `src/compiler/sbvr-typed.ts: inspectTypedRule`, `TypedExpression` | v2 já resolve papéis, Term/FactType, variáveis livres, duplicadas, não usadas, modalidade, referências e revisão. Novos nós exigem rastreio lexical e referências; **não** são implementáveis apenas ampliando JSON Schema. |
| Consistência v2 | `analyzeBody`, `atoms`, `evaluate`, `canonicalExpr`, `inspectTypedConflicts` em `sbvr-typed.ts` | Abstração proposicional booleana até 12 átomos; não avalia domínio de indivíduos, quantificador/escopo local, temporalidade ou falsidade por evidência. Não reutilizar diretamente para v3 como prova de satisfatibilidade de primeira ordem. |
| Experimental | `src/domain/sbvr-experimental.ts: validateModel, evaluateOpenWorld, quantified`; `examples/regulatory-experimental/project.mjs: verifyPilot` e `examples/regulatory-expansion/project.mjs` | Perfil separado `sbvr-experimental/v1`, observações trivalentes, binders locais, ramos, completude de domínio, guardas independentes, política temporal sintética. Modelos são JSON/YAML registrados nos exemplos; **não são AST nativa do BusinessRule**. |
| Temporal v2 | `TypedRule.temporal`, `validDate`, checagem de duração em `inspectTypedRule` | Metadados normativos tipados, sem cálculo de prazo legal. Experimental só tem `elapsedDays` artificial em dias corridos. Não converter P1Y em P365D nem assumir calendário jurídico. |
| Revisão e proveniência | `src/compiler/review-record.ts: inspectReviewRecord`; `src/domain/model.ts: canonical`; `src/compiler/compile.ts` digest | ReviewRecord liga ID e digest exato do alvo. Mudar regra/questão/requisito sob o mesmo ID em workspace vigente invalida referência; não alterar os alvos publicados para aproveitar nova gramática. |

O verificador experimental compara inventário de fatos, assinaturas e conceitos
contra o alvo v2 e REG12. A passagem dos 25 testes demonstra a semântica
experimental dos inputs, **não** que o compilador nativo já avalie os ramos.
Permanece necessário um contrato que mapeie a origem sem perda e diferencie
projeção fiel, recorte parcial e mudança de interpretação.

## 2. Contrato proposto: `sbvr-typed/v3` (design, não implementado)

Separar versão de **linguagem** de versão de norma e de revisão. Acrescentar o kind nativo separado `RuleFormalization` (prefixo `RFORM-`,
perfil `sbvr-typed/v3`), referenciando o BusinessRule v2 por ID e digest,
sem expandir a gramática `typedExpression` v2. Este é o contrato aditivo
proposto em `native-contract.json`; a substituição futura de BusinessRule
não faz parte de NATIVE-01–04. Os Term e FactType já tipados v2 continuam sendo referências válidas e
imutáveis na primeira fase; não copiar conceitos iguais apenas para obter novo
profile. Não unificar conceitos por nome. Se surgirem novos campos de
vocabulário, produzir versão nova explicitamente, sem reescrever os anteriores.

Contrato ilustrativo (IDs reais, exemplo parcial art. 9 §1):

```yaml
kind: RuleFormalization
metadata:
  id: RFORM-RC17-art-9-par-1-base
  status: draft
spec:
  profile: sbvr-typed/v3
  target:
    ref: BR-RC17-art-9-par-1-base
    digest: "<sha256: do BusinessRule v2 efetivamente validado>"
  sourceIdentity:
    sourceRevision: "<commit original fixado>"
    sourceLocator: 2025/normativos_52767#art-9-par-1
    sourceTextSha256: "<SHA-256 literal do fragmento>"
    canonicalCandidate: "<identidade canônica REG15>"
  review: {status: pending}
  claim: candidate-factual-observation-only
  limitations:
    - Exige determinação do desacordo e revisão de hipóteses do art. 9 §4.
  questionRefs: [] # copiar exatamente o inventário da fonte
  branches:
    - id: B-PLANO
      sourceFragmentRef: art-9-par-1
      modality: obligation
      bind:
        - variable: i
          conceptRef: TERM-RC17-C-INST
      when:
        op: fact
        factRef: FACT-RC17-F-DESACORDO
        bindings: {instituicao: i}
      assertion:
        op: exists
        variable: p
        conceptRef: TERM-RC17-C-PLANO
        body:
          op: fact
          factRef: FACT-RC17-F-ELABORA-PLANO
          bindings: {instituicao: i, plano: p}
```

O fragmento YAML acima ilustra a forma, **não é artefato válido completo
nem substitui a formulação existente**. Digest e identidade de origem são
resolvidos a partir do alvo validado, não de placeholders. A ausência de
unless no art. 9 §1 é limitação registrada e continua bloqueante; não equivale
a declarar ausência de exceção. Cada branch possui ID único estável, fonte e
modalidade compatíveis com o dispositivo referenciado, `bind` externo
universal para observações finitas; `assertion` é obrigatória.
`when` omitido equivale T e `unless` omitido equivale F apenas para o
**recorte de avaliação**, nunca para dizer que o ato não contém condições
ou exceções. Se duas partes do texto têm modalidades distintas, referenciar
seus BusinessRules e fontes distintas em propostas próprias; não converter
ramos mistos em obrigação ou permissão global.

Tipo proposto no compilador:

```ts
type NativeV3Expression =
  | {op:'fact';factRef:string;bindings:Record<string,string>}
  | {op:'all'|'any';operands:NativeV3Expression[]}
  | {op:'not';operand:NativeV3Expression}
  | {op:'implies';antecedent:NativeV3Expression;consequent:NativeV3Expression}
  | {op:'forall'|'exists';variable:string;conceptRef:string;body:NativeV3Expression};
interface NativeV3Branch {
  id:string;
  sourceFragmentRef:string;
  modality:'necessity'|'obligation'|'prohibition'|'permission';
  bind:{variable:string;conceptRef:string}[];
  when?:NativeV3Expression;
  unless?:NativeV3Expression;
  assertion:NativeV3Expression;
}
```

Não incluir `elapsedDays` nativo na primeira fase: a política sintética
REG16 é um **adaptador de experimento**. Temporal v3 inicialmente conserva a
lista declarativa v2 com evento e fragmento; uma futura gramática temporal
necessitará evento tipado, fonte, calendário e política explícita versionada.

**Invariantes de schema/compilador:** referências FactType e Term resolvidas,
papel completo sem coerção, escopo lexical por branch e por binder interno,
variável livre/sombreada/duplicada/não usada recusada; exportar grafo de
`quantifies`, `uses-fact`, `review-question` com origem na regra e detalhe do
ramo quando possível sem mudar os edges v2; IDs de branch únicos e limites de
AST/profundidade documentados. `all|any` têm ao menos dois operandos; campos
extras e tipos desconhecidos são erros. Uma guarda não pode referenciar
testemunha ligada apenas no corpo de assertion. Se um quantificador do v2
participa de condição e asserção, não movimentá-lo automaticamente para
assertion: revisão estrutural explícita necessária.

### Separação de análise e avaliação

- Validação estrutural é parte de `prd validate`; não observa operação real.
- Criar módulo puro de AST e tipos nativos v3 (por exemplo
  `src/domain/sbvr-native.ts`) e compilador `src/compiler/sbvr-typed-v3.ts`.
  O primeiro não depende de I/O; o segundo resolve RuleFormalization, seu alvo
  e digest, referências no grafo e aplica gates de revisão existentes.
  Introduzir o kind/prefixo em `src/domain/model.ts` e no gerador de schemas;
  não aceitar `metadata.status: active` ou `review.status: reviewed` nesta
  proposta candidata. O compilador precisa distinguir RuleFormalization de
  BusinessRule antes do despacho v1/v2 e registrar uma aresta `formalizes`
  tipada para o alvo BusinessRule.
- Criar **adaptador explícito** `src/application/sbvr-observation.ts` que recebe
  formalização candidata nativa v3 compilada e snapshot autorizado pelo chamador, transforma
  `factRef/conceptRef` em chaves do avaliador e preserva ID de ramo, nomes de
  papéis e assinatura. Reutilizar semântica pura de `evaluateOpenWorld` sem
  reinterpretar seus dados de teste; regressões do contrato experimental
  continuam verdes. Não acrescentar chamada automática ao avaliador no
  compilador nem converter resultado em `Evidence` de conformidade.
- Comando separado proposto em `src/interfaces/cli/main.ts` (por exemplo
  `prd sbvr observe RFORM-ID --snapshot arquivo.json --json`). Entrada snapshot
  explícita e validada; resolução da formalização e do alvo no produto, ambos os digests registrados.
  Nenhum efeito externo, nenhum `change apply`, nenhuma chamada de serviço.
- `T|F|U` é verdade factual no snapshot; falta de fato retorna U, domínio
  completo/incompleto explícito. Existencial em domínio incompleto com
  testemunha T retorna T; sem testemunha e domínio incompleto, U; domínio
  completo com todos F, F. Universal dual: contraexemplo F decide mesmo em
  incompleto, ausência de contraexemplo sem cobertura completa permanece U.
- Ordem de escopo: when F = outside-slice; when U = unknown; when T e unless T
  = exception-documented; when T e unless U = unknown; when T e unless F =
  applicable. Fora do recorte e exceção, assertion permanece U. Não transformar
  scope ou assertion em verdict legal, inclusive modalidade prohibition cuja
  assertion é conduta positiva. Não aplicar contraposição clássica ou
  closed-world a fatos ausentes. Orçamento de passos limitado: excedeu,
  erro/inconclusivo explícito, nunca "pass".
- v2 mantém seu analisador proposicional. v3 deve emitir diagnóstico explícito
  de análise indisponível/inconclusiva para AST que o analisador não suporta,
  ou verificar apenas recorte proposicional conservador sem quantificadores
  locais. Não usar assinatura de átomos v2 para reportar conflitos de v3 como
  prova; possível futura equivalência estrutural por branch e binder
  alfa-normalizado (sensível à ordem de quantificação), diagnósticos
  identificados por versão. `--strict` não se torna verde por falta de análise.

## 3. Compatibilidade, identidades e migração sem perda

1. **Congelar v2:** manter byte a byte as projeções históricas REG05/06/11/12,
   locks e manifests, históricos REG10 ReviewRecord e alvos de review
   (BusinessRule, OpenQuestion, Requirement), digests canônicos. A canonicalização
   existente `intent/v1` continua; não editar a função para recalcular hashes
   antigos. V2 e v1 continuam validados com seus testes e diagnósticos.
2. Gerar saída aditiva versionada (por exemplo
   `examples/regulatory-native-v3/rc-17-2025`) e montar workspace de teste
   com produto histórico v2 intacto + delta de RuleFormalization. Cada
   `RFORM-` tem ID próprio, aponta para BusinessRule existente e exige
   digest do alvo correto. Preservar IDs e identidades externas originais;
   não duplicar BusinessRule com a mesma identidade externa no workspace
   (`inspectSemantics` rejeita por sistema/identificador/revisão/kind).
   Não acrescentar sufixo artificioso à revisão LexFlow.
3. **Crosswalk externo ao produto** com candidateId, sourceLocator,
   sourceTextSha256, catalogPin, perfil antigo/novo, ref/digest do alvo
   BusinessRule e da RuleFormalization, estratégia (`exact-structural`,
   `partial-projection`, `deferred`). IDs do Navigator/LexFlow e digest
   da regra v2 não mudam. A formalização tem digest próprio, alvo diferente;
   não igualar artificialmente hashes. Geração determinística, validação
   do grafo e source pin verificado; se origem ou versão mudar, geração
   falha até nova proposta. Referência a snapshot histórico, se suportada
   futuramente, deve ser explícita e verificada; alvo ausente ou digest
   obsoleto não é aceito como atual.
4. ReviewRecord REG10 permanece válido para seus alvos v2 exatamente como
   publicados; uma formalização aditiva não substitui nem estende esse
   registro. Uma revisão nova e competente, com alvos/digests exatos, será
   exigida futuramente para substituir qualquer regra; manter versão do
   comentário, receipt e histórico. Não reescrever `sourceRevision`,
   `targets[].digest`, `recordId`, `projectionSha256` ou reusar indicação de
   aprovação inexistente. Se uma substituição versionada for planejada
   em NATIVE-05, o snapshot antigo mantém histórico e registros anteriores;
   verificador deve detectar revisão antiga como obsoleta no alvo novo,
   não corrigi-la automaticamente.
5. Produzir formalizações somente para candidatos selecionados na engenharia,
   mantendo questionRefs, applicability/scopes, modalidade, temporal e
   limitations em referência e crosswalk; proposta sempre draft/pending.
   Um candidato com interpretação pendente **continua** parcial.
   A representação moderna não elimina limitação, não altera BusinessRule,
   e não converte review.status para reviewed. Um rascunho estrutural/piloto
   não resolve revisão legal, evidência operacional ou política temporal.
6. Não reutilizar nomes/pastas de artefatos REG16/17 com conteúdo novo.
   Nova saída e lock de projeção; source pin REG12 continua identificável.
   O code review compara equivalência estrutural, fatos, assinatura, guarda,
   exceção, hierarquia, questionRefs, digest e limitações; alteração de
   significado exige proposta independente. Substituição versionada de
   BusinessRule é decisão de NATIVE-05 exclusivamente após revisão competente.

## 4. Disposição dos 10 candidatos RC17 (matriz REG15, seleção REG17)

| Candidato | Estado/decisão de engenharia nativa | Limite preservado | Teste de aceitação mínimo |
|---|---|---|---|
| `RC17-art-8-caput-base` | Migrar candidato de guarda e exceção primeiro: branch único com when original e unless separado. Fatos de incisos I e II são evidências distintas; guarda usa avaliação humana documentada. | A-11 composição dos incisos; A-05/A-06/exceções §2; escopo da oferta e não sujeição; sem classificação automática. | Guarda T com ambas exceções F dá recorte aplicável; prova exception I ou II gera exception-documented sem autorização; exceção U gera unknown; avaliação de composição ausente U; guard F fora do recorte; conduta T/F/U não é veredito. |
| `RC17-art-9-par-1-base` | Migrar recorte de witness: universal instituição na branch, exists plano local em assertion, when desacordo. | As exceções §4 e desacordo por situação não modelados. Não introduzir unless institucional amplo que oculte outras lacunas. | P1 F, P2 T => T; todos F e domínio completo => F; todos F em domínio incompleto => U; guarda U retorna unknown; guard F fora do recorte. |
| `RC17-art-9-par-2-inc-I-base` | Migrar recorte de conteúdo mínimo em branch por plano; nested exists procedimento/etapa/prazo/complexidade, **mesma testemunha de complexidade** em seis predicados. | A-07; existência de exemplares não prova suficiência/conjunto completo nem adequação da complexidade; limite do §3/temporal separado. | Seis relações T em mesma tupla => T; justificativas distribuídas entre complexidades sem tupla íntegra => F completo; dados ausentes => U; incompleto sem testemunha => U; incompleto com testemunha => T. |
| `RC17-art-9-par-2-inc-II-base` | Migrar recorte conjunto elaborar/apresentar: exists plano local e exists autoridade, all requer mesmo plano testemunha. | A-13; §4 e incidência do plano §1, prazo 120 dias não calculado. | Mesmo plano elaborado/apresentado T; eventos em planos distintos com F explícitos => F; falta apresentação => U; domínio incompleto => U sem witness; desacordo ausente unknown. |
| `RC17-art-10-caput-base` | Migrar **dois ramos explícitos** sob guarda de alteração única; B-EFETIVA factual e B-COMUNICA com exists autoridade. Modalidade obrigação herdada. | Incisos I/II têm marcos diferentes; prazo anual e 90 dias, A-08/A-13; sem inferir um evento do outro. | T/T, T/F, T/U em ramos distintos; guarda U => ambos unknown; alteração não exclusiva F => ambos outside-slice. Sem somar verdades como cumprimento global. |
| `RC17-art-3-par-1-base` | Adiar migração integral: somente filiação e uso do nome tipados nativamente. Necessita avaliação das condições dos incisos I e II e art.2, com composição sob revisão. | A-10 (provar simultaneamente condições), A-01 clareza; não liberar permissão por filiação. | Antes de criar branch compostas, propor fatos e binder para condição de tipo claramente identificado e inexistência de tipo externo, com evidências explícitas; manter pending até interpretação revisada. Teste negativo: filiação T isolada nunca resulta em autorização de uso. |
| `RC17-art-7-caput-base` | Adiar decomposição: informação genérica e aplicabilidade declarada já tipadas; representar três classes e extensão do parágrafo único via fatos/branches de escopo distintos sob proposta de vocabulário. | A-01/A-04 para incisos, clareza, canais e correspondentes; não exigir simultaneamente classes onde filiação não se aplica. | Uma classe ausente não torna outras classes vacuamente T; filiação desconhecida permanece U; conteúdo de parceiro não acessível não significa dispensa. Vincular provas aos incisos I–III e contexto, sem autoaprovação. |
| `RC17-art-8-par-1-base` | Adiar integração de dependências normativas/temporal: vínculo anterior e instituição são guardas nativas; não presumir incidência do caput. | A-11/exceções §2 e prazo de um ano da vigência (sem cálculo). | Só vínculo anterior T não decide incidência; hipótese/exceção desconhecida U; nenhum ano convertido em dias; marco e evidência do prazo registrados. |
| `RC17-art-9-caput-base` | Adiar composição de avaliação global: predicado único "avalia aderência" não é conclusão de aderência. Precisa de modelo de cobertura por dispositivo e vínculos a evidências do plano, não apenas mais operadores. | Escopo dos resultados, applicabilidade e evidência; não inferir comportamento de toda instituição. | Avaliação registrada com lacuna/questão aberta não promove conformidade; prova factual distinta da cobertura. |
| `RC17-art-9-par-2-base` | Adiar duplicação: recorte REG12 repete inciso I; inciso II tem piloto próprio; precisa de representação de contexto/agregação por filho sem criar testemunha indevida. | Composição do conteúdo mínimo e dos dois atos com prazo; exceções e aplicação do plano §1. | IDs/contexto dos incisos preservados; agregar não gera testemunha ou equivalência quando filhos têm fatos distintos ou domínio incompleto. |

Essas disposições se referem à evolução do perfil, não a autorizações legais.
Mesmo os cinco pilotos selecionados permanecem parciais. Os outros 23
candidatos parciais RC17, sem rótulo de perfil-engineering, permanecem regidos
por suas limitações e workstreams da matriz, fora deste lote.

### Três pilotos REG16 fora do recorte de dez

- `RC17-art-3-caput-base` e `RC17-art-5-caput-base`: recortes positivos de
  conduta sob sugestão e **ausência de autorização específica comprovada**.
  Adaptador deve preservar predicate
  `F-SEM-AUSENCIA-AUTORIZACAO-ESPECIFICA-COMPROVADA` positivo do REG12.
  Não trocar por not da autorização (ausência de registro = U). Casos:
  ausência comprovada T/F/U, guarda fora de recorte, domínio incompleto.
  Não implementar composição §§1–2/§§1–3 nem limiar de sugestão;
  questãoRefs continuam bloqueantes.
- `RC17-art-10-inc-II-base`: nested exists autoridade e observação de
  comunicação; prazo 90 dias desde efetivação consta temporal declarativa.
  Portar observação factual primeiro. A operação `elapsedDays` REG16
  mantém `synthetic-calendar-days-v1`: dia 90 T, 91 F, datas ausentes ou
  invertidas U, datas inválidas rejeitadas; esse resultado **não** é prazo
  jurídico, não usa vigência/publicação como marco e não substitui
  comunicação inicial do art.9 §5. A-08/A-13 continuam pendentes.

## 5. Sequência de implementação e critérios de aceite

| Etapa | Entregável/código proposto | Gate de aceite |
|---|---|---|
| NATIVE-01 — contrato aditivo | `scripts/generate-schemas.py` com RuleFormalization e `typedExpressionV3`; novo kind em `src/domain/model.ts`, schemas gerados e perfil. | Schema v1/v2 rejeita sintaxe nova; RuleFormalization aceita branches/binders; rejeitar ID duplicado, alvo ausente, digest obsoleto, active/reviewed e modalidade incompatível; CI detecta drift. |
| NATIVE-02 — validador lexical | `src/compiler/sbvr-typed-v3.ts` com resolver/guardas e chamada explícita em `src/compiler/semantics.ts`; compartilhar somente verificações comuns de revisão/temporal sem regressão v2. | Referências e edges corretos; variável livre/sombreada/duplicada, papel faltante, tipo errado, scope quebrado, modalidades diferentes rejeitados. Pending/partial/questionRefs/formula ausente/condição ou exceção sem representação seguem unsupported em strict; active bloqueado. |
| NATIVE-03 — observação factual | Adaptador nativo e avaliador puro aberto; CLI explícita e snapshot schema versionado. | Reexecutar os 40 casos RC17 (15 REG16 + 25 REG17) com mesmos fatos/expectativas de observações via adaptador para os modelos migrados ou nos fixtures de compatibilidade; escopo/branchTruth não vira resultado legal. Guardas e exceções independentes; domínio incompleto, U, contradição, limites e tipos exercitados. Temporal REG16 permanece em suíte sintética separada. |
| NATIVE-04 — temporal/vocabulário | Eventos observados e políticas explícitas versionadas; manter metadata documental e política sintética em testes. | Marcos não substituíveis, datas ausentes/invertidas U e inválidas rejeitadas, 90/91 sintéticos preservados; sem política jurídica revisada não calcular prazo real nem um ano = 365 dias. |
| NATIVE-05 — migração seletiva e revisão independente | Gerador opt-in e crosswalk, source pin REG12, produto histórico intacto + formalizações; futura substituição somente após revisão competente e evidência. | Geração determinística; mutações de origem, assinatura, guarda, scope, modalidade, questionRefs, limitação e digest falham; alvos antigos não aprovam novos; snapshots/locks REG10/16/17 não mudam; sem aprovação ou evidência fabricada. |
| Futuro — decisões legais/evidência | Propostas de interpretação por ambiguity/fragmento, responsável regulatório autorizado, dados operacionais externos e evidência de versão/tempo/cobertura; política temporal explícita revisada se necessária. | Cada resolução depende de registro independente e alvo/digest exato; aprovação nunca decorre de testes sintéticos, interpretação permanece pendente se não comprovada. |

### Testes transversais obrigatórios

- Regressão total `npm run check`, `npm test` (incluindo
  `tests/sbvr-typed.test.mjs`, `tests/review-records.test.mjs`,
  `tests/regulatory-formalization.test.mjs`, `tests/regulatory-refinement.test.mjs`,
  `tests/regulatory-structural-review.test.mjs`, `tests/sbvr-experimental.test.mjs`,
  `tests/sbvr-expansion.test.mjs`). Novos arquivos de teste nativo v3
  acrescentam contratos negativos, não editam assertivas antigas para
  acomodar novo comportamento.
- 44 requisitos e 215 casos históricos RC17 permanecem no produto de
  cobertura original. Verificar contagem de perguntas/ambiguidades, os dois
  ReviewRecord REG10 e target digests exatos antes/depois de geração. Mutação
  de alvo existente continua emitindo `REVIEW_STALE_TARGET`.
- Validar `prd validate --strict` nos produtos de revisão relevantes: o
  bloqueio esperado continua demonstrado; CI de engenharia deve testar os
  diagnósticos específicos, não desabilitar strict nem aceitar falha genérica.
- Testes de isolamento de linguagem: reordenar quantificadores não pode ser
  tratado como equivalência universal; trocar um papel e usar binder de outro
  ramo é erro; duas testemunhas de planos diferentes não satisfazem same-plan;
  composição desconhecida de A11 não é completude; ausência de evidência
  factual jamais vira F por convenção implícita.

**Critério de conclusão REG18:** contrato aprovado para implementação em
etapas, com escopo e garantias verificáveis. Até executar as etapas com
provas independentes, `sbvr-typed/v3` é proposta arquitetural, não capacidade
existente. Não há alteração no catálogo LexFlow, fórmulas PRD v2 ou
ReviewRecords, e não se declara conformidade da RC17.
